Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871749;
	b=XJW5oTWp7efhn65pNdufRhG7sjmJXTdB0Jk7Q3nxJmhSZyPpfZ2JsWERaAGkblIJyIWM
	 wU8luqG/Xj5ZjS1ohWuspWqMSKR3kPqfNRVLfUSO3ryrWfy1q6T7/8mux584BwoQQeGMb
	 kjjRkuf7WJB2NEp5kZpPmfLTk8qegBuvB/2FZrmFKSuNzE7YqHQbyf01fkWOaoxXJqpKX
	 WUSlfi+SpYF0SVi5xqHa1OCK//JH77JTNekQ/ugZ+JjotrWw6sA6Alobw4y7OSwHxCQay
	 y9Ryj14ngIoCERiD0bRXlXwDadResFH8nNFWdVtijtFWGndY6YkobGnAnFxre78Ct4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
	b=XlZ+KRqQjFC0V6T9wBzIslrWSc0nhuLA4YTFZDTOvFCh38tahK45xHlBcd/DL5sugJAO
	 8lum4VI0iVfMq3fFIPSrN89AFIIggoOHYNeksd+Mwehbp5/JeAox5G3tUwpWetFB9sphv
	 ZMaIUmRAEmCtk8YiPJHlDCy7U72DaexBaAMGmAajaHazd5LGidcc3+zES+gZhhdnnmyw/
	 l92R09GEtY7xMYPQNETuHGRApTZnaJqYP4tbJCmGS7rbkr111Y25SwsNfJY/GstYNLiKl
	 Al7P1pJavszMpW+5cN2yVJ9BBX+fQ02kwafEj9wqCurAw3DqNeNGc91g8jZx069/wjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxUqxCYK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PvmYsv8f;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8CD606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E8CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BxUqxCYK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PvmYsv8f
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLFR85E3778547
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:49:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=; b=BxUqxCYKAa1edmgh
	dFJsPoB10kRypJzUBn382URmMcyvu/2GBtB2Gm+dwuYpyy1orak2N8kPpJI0wWTV
	hAOAZNU5QawxD/pQEQREJLIhXzQ7uP7fhVU7rYngJPF2aDCr1hewWbmsvMiinYZx
	O7m10CDbIpbd9x/66jaBtQGV7XfX70dz52fddFKBXoX0Aa5uoUKwl2WLXS/Q3/8j
	77JJ4LfNQK2EjgvCvYGE4fyoa/0zRz5sY/KrZRW0kXbdBLRMlP1NdcpSpfvp8e5z
	6KlAXlB9as1S1LmZyP4S1CfsK7OdDWiSdbOHyMoPh1pmNtENS58SfPnX+0xmRycg
	d/1RFA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq64s0ev1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 16:49:08 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f583ef6a8cso20855955ad.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797871748; x=1798476548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
        b=PvmYsv8fiWu9QV/AmbiY/i3PLZHtIhj7DW8WMIttHpkkyPNGPQgxc9WbWnTA/kcYDj
         9tfqdO3TLTP/gHX8h6yhpuvDI3lDqexo4gvu+pVUyj8au4Hj/h57U6pX+tyFSc6mn4i0
         TiItuAlbcNu3O1juJ+hgcfvlBrHHbNFnMXKuVnQpihQa6vRP7IVQNUJHxpft9+Qvi1Lo
         wNIGwp7qdGK4+JjAHTUWDiN/dnp+4lXZOruH76NcjCWt7VRnchLJU604RLw//4rdKdvK
         FSJN5XTP4xpQ+zkIkS1e4lUbL6wvaX7CpqCoGT8ggpCSfs5VjpzpPKxtvgiNyNLuQSA9
         xEMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871748; x=1798476548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeEFvqx8DbujDNxjJKvHhCRxokIsJzkLgQdFE4FRhJA=;
        b=NWfTsvkKhnM4CukkkfL/xnygTJ0gKh57inVfK0yO4CZXHMYL5DNs1dFihD13HUPPb+
         jJD/+2lBHd8St5NrwpfvRd/m65JYb+ItAIRw6Gp7+qvMWm8B1T4yZoOFS7F5LoFF6OTm
         jZhSgMEx6NNxtdoZvvGhY07EhOqqp3EbysSoPdQhsR3DemKJSb4Ww4StM/PyfJA2GE6a
         GT1uDYPh5qjY4yB2EScuU2DlrIjLAZmFnkjDJP9sAIlAECHPM+JSXATqioit4tTJlZMv
         EBEbB6L9o5JCpCNcN8JZZKqJn44ccMQDP+ZUeCRvQDX1K8v990rwyYqZwLe02oaqkI5J
         fjdA==
X-Forwarded-Encrypted: i=1; AL+hErH5AVhL/qKyV0/h4XRMoO+SlVZ5a3MAgB1R0GuCA2BcDjUmtd1aPP+cIOiAyvSEzrGngEDM3cBvdWze@vger.kernel.org
X-Gm-Message-State: AB4q+uEg/ncW0fG+hjjaXGIQv3AVv8w9oUzt+FFOyiQkC2ivuLs93vC8
	DvOpKuB6oPSvPH3fQJZwod4hwdVvf1v8+1RWorCVKexgOgqCi0sQo6pTo9SUIEPxjIHSzbO5eHy
	j1QJUz3VW0tX7dl6Mf3MnSkfelgsgkLxVuVwfkRH0Y6sXJXYspeAqtlwDIaUhsfKY
X-Gm-Gg: AZFdTZd7l6iV5SR/C3P2kJnkKRczUVvxMg1rwnywdXQZ5OK1YQqRiGsASr0NJuSyiVt
	wLhhqArsHayG7jvQeVUdfyCljkylSzHzmwCyMsiXHrnLrBxvn44ONnRFAYgnrtgs7o5dNc0iHGg
	WIPozv3jytm4IjePUZSHSFWTR0Lu46acb7k1WAKbdUOv9d5RqcBaXpnQSYD3g8WU2zGGy4cqLqP
	dx3zzxmh3yuyPVx8kZATpzhtaYKN6vq8qe/KmypRVvIOw2CDepwIABOnqIGCiUwVdMu/Btb7Zba
	EXS3N2YJ0aRXOfZhLti8hDtYcqB7gABRFlXi+2rWZQFx/sEGZmCXwGutOsgUBYD60txSF/qyRzy
	+XKp/rxPn/SPxMZIIn2CzGAOXueuTX3DOj3IYFlvQKnI4eta81ES2lfD9XyazdJyPlYmDFQzX0I
	wYZIO7UpBF+9H9NnmnAQ==
X-Received: by 2002:a17:903:98f:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f58cb3020bmr55761195ad.5.1797871748117;
        Mon, 21 Dec 2026 08:49:08 -0800 (PST)
X-Received: by 2002:a17:903:98f:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f58cb3020bmr55761015ad.5.1797871747567;
        Mon, 21 Dec 2026 08:49:07 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7bfsm48988945ad.37.2026.12.21.08.49.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:49:07 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 22:18:43 +0530
Subject: [PATCH v6 3/3] arm64: dts: qcom: nord: Enable PCIe controllers for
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
Message-Id: <20261221-nord-pcie-fw-dt-v6-3-373b2dc73f48@oss.qualcomm.com>
References: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
In-Reply-To: <20261221-nord-pcie-fw-dt-v6-0-373b2dc73f48@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871724; l=4624;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=1Uv070F6oNCi4l0ZUTmnZacpkOd9yojyCmbLbgLzLUc=;
 b=TWIgX2uIkfbl4AAF+br8wRhsRghafEIKSjhcOK2wldiz/Xkuzs1E+Kr+Ve6Xqw7o1MLApWj8G
 r5d6v5fsy9iB6Yz7a54UOQ/Pxs/OahHAl6zW2EFMSz1U9ycdIBfhynQ
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfXxbWrf13MSu53
 rhxvBqxVp4wg3iRg92/tZjGNUpF3+ZjUkyx5GlG4+vv1Ex6mMDE1SR0sbbkyNY3DnsGQr705Bmd
 ldVQLfq1xrXG1+7OeMU7XShZST3J++qlbjt6nl5OTc9xVxXliPSZS/VhU6hv7GZBB3KMBy1ef+5
 MTWOX6TEof/qjlsByIrd2P/m3LnF3xe9ImHhxoS/O01AUoqZUUc+mFbXEVRRVm7XH79+l/JAxp+
 RT1duF0asBCjiUq9lUuGJDrxNaJiRvyCgOoZx5JnHqgTYQrOy1r2HjSF4khIzSVSdK9a7aOWCSa
 z5wfpsLrfmnhJbHoy+NYzDUKCjCdqKyBNdl09+1HRUKpyj6r2YmwMJON45QC7erm0JPFH1zoA/k
 W1C+BmCV1D5vCsfJhxg4Cg4huMVbwz58j0WgmERf/ha8GAlzKeut9uBeOy1qW+Pa1A5HYU3ZcAQ
 HoL/HnaKSHhNnH3zT8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MCBTYWx0ZWRfX/pvWAchGon3r
 CDF1vXBD2q62xuKBLoGZ4V/g8NEc2zAoCegvRVqUlYSCMzAO2DdI2qUfr7Y3y3DU2EQnS9L/Mje
 BvUj+hVwtKD2/6gnUZ3ufKUms7NOWq8=
X-Proofpoint-ORIG-GUID: gVpC6LGebRjUN1hIzdTkTw1StA2RdMzA
X-Proofpoint-GUID: gVpC6LGebRjUN1hIzdTkTw1StA2RdMzA
X-Authority-Analysis: v=2.4 cv=Yb8odARf c=1 sm=1 tr=0 ts=6b295884 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=d-EAOaGyia6xhvSxxZ0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 clxscore=1015 impostorscore=0 phishscore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210040

Add GearVM-specific overrides for the Nord PCIe controllers and enable
the required SCMI power-domains to support PCIe controller enablement
on GearVM platforms.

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
index 5514f9a6f49f..c528c7e07d64 100644
--- a/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-gearvm.dtsi
@@ -2098,6 +2098,42 @@ &i2c20 {
 			     "perf";
 };
 
+&pcie0 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x50 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi5_pd 0>;
+};
+
+&pcie1 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x48 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi6_pd 0>;
+};
+
+&pcie2 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
+	reg = <0x40 0x00000000 0x0 0x10000000>;
+	power-domains = <&scmi32_pd 0>;
+};
+
+&pcie3 {
+	/delete-property/ num-lanes;
+	/delete-property/ reg-names;
+
+	compatible = "qcom,pcie-sa8797p", "qcom,pcie-sa8255p";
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

