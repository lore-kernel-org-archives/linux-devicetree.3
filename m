Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737576;
	b=vDNTMySmGoCGEOIPJkKHoTOLEfxsBJG7nSXWOY38BRlIoQA9X+9d8ZmF4oo1cpOPrKFV
	 qTVk01Tv/uYfXnvDZXVHff1etE3LoaIEC7pkd8qOh8vz13ZCTmhqU/dHt0iOHJSE7f/ai
	 wUtGKw71HkJmQIBEfxRM7zm3FJa/d8H44RZzU8NMvou/SIRwQceO4moT3vnpyM7AqV9Kv
	 IQS7sAQ9TQJu0IICXxaFXUoGmkeB7Q6NRjVZNKP6SSGDesXpEf7pETjo8mDD3ZOlLVQAu
	 mffuUTa7u2dCbY9symxGffQQGoM8mnWx0sX+8BEsoEpbruVdnJoLjmSEAndJv0qYihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YM15UszL2+9b/t3gSGAoVT+BEuiTywFDzNrvpNnXEW0=;
	b=JZ80M6bd4pzMdBLalXlxlySvMqO9AzQmEPsFl2bWLJZ7EyfhooAOUqu9CLeDVnMUwH2p
	 KA3PoidUOL8d9cVE9tX4tK3ri7DkHSXUFilWpABTWBmWZfRCZvkNhYLCiWnAfca5xAym3
	 rt//GjV3YDsTCeKkOSgjPLfuYvXcc1jtyJjwQ6BEfk/Wggsa2TC/ECCWbuQ72hzcq124C
	 KdMBfhjCiZTH3xYzDoHjXKTZtcxLZHq8fiRaNNfjVDljWd/+lOmdhLRmOp9heIz4O8cHE
	 PqqCYwb8ZzF85LHhryiweyLPJxklngQtYCdZvEJLflDj2jHNbqxmNb85/+QOxZfXITw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmmFxDuG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GS23YqHt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E22D606A336
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 13:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E22D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gmmFxDuG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GS23YqHt
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBnsb228968
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 13:46:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YM15UszL2+9b/t3gSGAoVT+BEuiTywFDzNrvpNnXEW0=; b=gmmFxDuGN/G965EL
	BI8GUeNpLzhEq6k9cN5IJ5qHuYYY8VOExtwI9E/h/8NkM6SzAe0VzDGY4wp0WaA0
	8Ve7kgoAgr2SwmlFZIF7ahztTQXgl2oq6zm93tHgq9kuRy/f7icjESfGG5uaA/BZ
	6yYTkkkst5RfTEfJE5lqibGrPUStU9gabFuCJD813W1yxd4FIfpaLGokrIQ52bR7
	/r4k0XQLdyHHDcOvyvEhjMuwGWkQgQLMD59azmM1JvwumGTOB9m9dmwOP53ao3si
	2C9kTtf16TxGHUELOXfDXNR1mT4KMxHKsVGd3eG6XEINMpQbTJb+ptjZSCoK5SH9
	4RUwcQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3btvw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 13:46:14 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f09a37f41dso43877155ad.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 05:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796737574; x=1797342374; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YM15UszL2+9b/t3gSGAoVT+BEuiTywFDzNrvpNnXEW0=;
        b=GS23YqHtsFhUHjgTNnDnfmxd/yPm4kVSSmyqvp4WoCCCpdy+8z5uXbuPJ0E/BvkbNm
         XPI5NG8r6R2oQFCadSjlO+bWvzOcWXKsBve87GciVmrmB2MR0g+L6DY19XptKWeswv3t
         Amgw/aZibipbOQ3PlnkvNsk46G7SyGkwNYde9CfeUY7Z+8z0HKamefMwslnzJxf/Fo5r
         6xAwo5kOB6MilX2L9WXb77/u1PEG1B8uPTYLA9oVJCYoHxL/YLeL2nuUqhbBrWVq+j4C
         wPLm/iLDOcASZOam0MqJEka99l1jxYXbGDdRLTT5B5WIKo2pKUDoSdyM7PdGJttdfFaF
         fEdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737574; x=1797342374;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YM15UszL2+9b/t3gSGAoVT+BEuiTywFDzNrvpNnXEW0=;
        b=RMIGHg76o5vDGSARp7PB/uD/FyPv/HZ2KVoL+JkrglSod7GQI2Mp4VTIXcVo372LCA
         BxjnABC2Xr4DrhJTrRTGU+dox8a7xn40imu4oWB043+x/iZEuc97Wemz2u+HVLrep4FM
         Fgg2NZ+KsGar6rgAxjrIJ1SBjz/9XOEXNKOFGE/SPzwGgbUMJZCdspIONbzgMJDgykl9
         uA24JK/MbsixDDflKt7Fv5K1AAo0QskAwuvLFKcEwd7KtbhI9kSJvtPqjjovKOmsEWJb
         egnb3Sje6wdE/oEcStKFirnBJYMw3fkkmEgh5ehUjIaO/knvLyuD8WJemUq0BiroPxB5
         9tjA==
X-Forwarded-Encrypted: i=1; AL+hErG6zFXlEZLiPcKBVGE0AJ7zudUIhLPh+EYa0dht7j96qni/wnJjd88ZLeeApVTnfoAWVLxfqc0ytn7J@vger.kernel.org
X-Gm-Message-State: AB4q+uFUdJt7Cd5Oot0GJa9rwYUnljZ5yyQDsa9+eHHHVCnKPLM0u9fa
	z0pK8t9ymjcgRv7OM9Hr8J6t5avvIxIHZ54x2ChGY6S3r7RWwEGM/fFWieYxfcwGZpQuLIqMuy2
	cUUXC+kz4DWJuFF6LtHfEV19blfDJuB7DWAZTVg5Pn5QNl7H32BQVyQZOLxoE1hLP
X-Gm-Gg: AZFdTZcbjxL6QdSujYbHpMmiuI7Mktqds33KDI923hrtFt3yp5WBlqamvLiDvaEhvjD
	VKnmmzqj6YX/eaVYML9+fVROHQ4lTiKf/R8Nzo1Sd7hPNZ5wx0mLCIYQzE1kRYmVUnDNNwEXSuX
	w/28ZdvWNKiz6q7npJvuSh3jgj6eyQIkeKoQtPsJoHo7AvIEARZbOcSf2zRBf6UqRFTIshaYGgr
	mh1fep3nN82/A/YhdFvHHL4K0/E4DJYKEug9FrBaJ7KMRQYMoBJOdWpDsqOoz8wdfjTHYwl1Jg2
	e9012KrPJoNvCq4qbV/8D4rAhzJ61vcw125pSAqPLp/zJmEKNJwKwqp7vilVPtm5IlI51M0AOVc
	4NTAk12ZIM1VSFZjas/Jn221Q33nq7DeqTcG6wzaP2xKDwYVyATHgIUVlxILxc8frP3Sb4xBWXu
	eyfmO4Zuo=
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr12298820a91.0.1796737573737;
        Tue, 08 Dec 2026 05:46:13 -0800 (PST)
X-Received: by 2002:a17:90b:3d88:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b5e046a36cmr12298786a91.0.1796737573046;
        Tue, 08 Dec 2026 05:46:13 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd406afsm4692217a91.12.2026.12.08.05.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:46:12 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 19:15:56 +0530
Subject: [PATCH v3 2/2] arm64: dts: qcom: nord: Enable PCIe controllers for
 GearVM variant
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
Message-Id: <20261208-nord-pcie-fw-dt-v3-2-b77d42b85550@oss.qualcomm.com>
References: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
In-Reply-To: <20261208-nord-pcie-fw-dt-v3-0-b77d42b85550@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796737557; l=4633;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=nYRP/A/etQJAGAZHNDAVxaXETVt5uupRqZRPBYk/+gE=;
 b=HVlon4Phx7Kx8StEduVqN9kXteVrXVQ/7FPAONg5eBDu4bbsuNUd30vS4XiSIF8sEqw5Ro6SN
 fpPOw5BdukCAqQJU2DvdgeL9plL7ZttHAdY3FOSR5EzB185IHcn4vgk
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX/dZwy1a+Zj4i
 Pyiv0fk4+RyGsjycBWi3Ndw5v8pgnlYgt7L9QfuHXQXoabFyEVMV7EisxhCDZQg2MQXLZhxHnW2
 m8MtYhRGpXBcpVPRo4Y5dRnGJcHSCSb2ZihMcFPDUInjKhbDHtNin3yA7SsmyRwNJTCnZJ98NSp
 owjExvVhZ1+lSjNcwYZBYRs7SZR6Grx42aor59suVzQniMBu1DLAbP5zoMcQ7KHmEN63V3yXI6l
 q4MLxrn+oh17l/Bi18grrUAKpVLLeiwY7v7TKdiy0Bcf0WRsgXnHeFq/MkIQpawpmPYHASc5NZ9
 BD4yo4Vczh4gIe17Z2QQ28WdC8OxMMUWALSpPlGpkMXTVazbPsaOx7LDgEgP8WBMBgvUFoWVPg2
 Rs/tTmixWinU3jSYaCbyPvVb5k7VdmeJaimSSZU2Q+rRf6+wUAFWU3KOLoOwxZON6WSS2BIri9t
 EuN3Uzrh5nuFB0nF/cw==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b180a26 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Wd-8EyyIrDQTUaMwSw8A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 6RLYwEuAvsidD01NoL9RcqQfhW53kIt7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NyBTYWx0ZWRfX2p6lEDeykDTp
 ODEPjdaaEiGxK3f1qe44S0ES+TkPcutd6g0xoalGa+dLGTrvNGcZTQ1qMoXvSSH4Y+a+jhnEOF4
 a5pN0PIPV9ipcpkr+9L8n+pLOXP6H0M=
X-Proofpoint-GUID: 6RLYwEuAvsidD01NoL9RcqQfhW53kIt7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080047

Add GearVM-specific overrides for the Nord PCIe controllers and enable
the required SCMI power-domain providers to support PCIe controller
enablement on GearVM platforms.

Add a 64-bit prefetchable memory window to the PCIe ranges in
nord.dtsi, shared by both the embedded and GearVM variants.

Enable PCIe0 and PCIe1 on the Nord RIDE platform.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
Note: The GearVM PCIe nodes override the nord.dtsi nodes in place. The
node names keep the unit address of the PARF register base from
nord.dtsi, while "reg" is replaced with the firmware-managed ECAM base,
so they no longer match. This triggers W=1 dtc simple_bus_reg warnings,
which are known and acknowledged.
---
 arch/arm64/boot/dts/qcom/nord-gearvm.dtsi | 36 +++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/nord-ride.dts    | 16 ++++++++++++++
 arch/arm64/boot/dts/qcom/nord.dtsi        | 12 +++++++----
 3 files changed, 60 insertions(+), 4 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
index 5514f9a6f49f..3115913927ce 100644
--- a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
@@ -2098,6 +2098,42 @@ &i2c20 {
 			     "perf";
 };
 
+&pcie0 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x50 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi5_pd 0>;
+};
+
+&pcie1 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x48 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi6_pd 0>;
+};
+
+&pcie2 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x40 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi32_pd 0>;
+};
+
+&pcie3 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,nord-pcie-fw", "qcom,pcie-sa8255p";
+	reg = <0x4 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi33_pd 0>;
+};
+
 &qupv3_0 {
 	compatible = "qcom,sa8797p-geni-se-qup",
 		     "qcom,sa8255p-geni-se-qup";
diff --git a/arch/arm64/boot/dts/qcom/nord-ride.dts b/arch/arm64/boot/dts/qcom/nord-ride.dts
index 1af4117d24d7..3892830cc58a 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride.dts
@@ -45,6 +45,14 @@ &scmi3 {
 	status = "okay";
 };
 
+&scmi5 {
+	status = "okay";
+};
+
+&scmi6 {
+	status = "okay";
+};
+
 &scmi9 {
 	status = "okay";
 };
@@ -241,6 +249,14 @@ trip1 {
 	};
 };
 
+&pcie0 {
+	status = "okay";
+};
+
+&pcie1 {
+	status = "okay";
+};
+
 &uart4 {
 	status = "okay";
 };
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc496..a877b388faa8 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -1894,7 +1894,8 @@ pcie0: pci@1b80000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x40200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x40300000 0x0 0x40300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x40300000 0x0 0x40300000 0x0 0xfd00000>,
+				 <0x43000000 0x50 0x10100000 0x50 0x10100000 0x8 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -1965,7 +1966,8 @@ pcie1: pci@1b88000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x50200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x50300000 0x0 0x50300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x50300000 0x0 0x50300000 0x0 0xfd00000>,
+				 <0x43000000 0x48 0x10100000 0x48 0x10100000 0x4 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -2036,7 +2038,8 @@ pcie2: pci@1b90000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x60200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x60300000 0x0 0x60300000 0x0 0xfd00000>,
+				 <0x43000000 0x40 0x10100000 0x40 0x10100000 0x4 0x00000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";
@@ -2107,7 +2110,8 @@ pcie3: pci@1b98000 {
 				    "mhi";
 
 			ranges = <0x01000000 0x0 0x00000000 0x0 0x70200000 0x0 0x100000>,
-				 <0x02000000 0x0 0x70300000 0x0 0x70300000 0x0 0xfd00000>;
+				 <0x02000000 0x0 0x70300000 0x0 0x70300000 0x0 0xfd00000>,
+				 <0x43000000 0x4 0x10100000 0x4 0x10100000 0x0 0x80000000>;
 
 			bus-range = <0x00 0xff>;
 			device_type = "pci";

-- 
2.43.0

