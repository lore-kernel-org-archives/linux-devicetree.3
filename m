Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778338;
	b=p4ohDvqRMvpIVNBCx3rbwXpJJ4Xu5dFzWBfF+3Ogx5mcQkjIIGyrK4rF8azEcGHANDew
	 dwgwMcg172JD1M9wEWrrG1HymiLkI9H2YiLdxEqKm0yLIPLwbOz7p7Id2/ONnmW89+3K4
	 hSeXK+65NqPq5FMKDxNq7E/zkxfhYoXKgGhAU8Vi7Cck04/t5UO0LUYVM1w2r+b//T57Z
	 1YxBG6JXQZ/MODptxPgTRMpd8kiDLtV1QkB+759aZiWOPbLxxgHc8EuL4dQwj1WXHqhv4
	 bGzPa8AyxZ9h7qtLsksp+Nr0kNwkAtL/iXVUoJdzltFV3xQPhS+M3kKJcJGfLq6el2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
	b=cidncg112OcZyuhy+PTOVk3MK8XZ/BAsdn/+vvSKVx2j0yUcX2U/Vo6ToieYnn9/k+5J
	 SXMGIIReE2vtKpnOfvfiRUuhL3iff+xlnIVWm7e2HIS1039nsB9UKOlh/ioNC/ixwL06l
	 IGwyXaIRQEZ0H1jNbQ3tThmGflG5j/snU1PzZpYBSS3X7XTM9rOAeGpRkRhqsPox5JnNN
	 sOmYzwh5/G2BnuqWtsoqwtBonb+McckgoCarzP8Jax1kY84zsGl51GlYvapOmrfyWnQcx
	 PCyunxYHg7Y9yDIt0k/FSFsg8I4fE8AOx5kHbZRB9w1+iPesWHEfJ5zwbFk95AxDfRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hrw7yHuc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShozidUP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9A8606A33E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9A8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Hrw7yHuc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ShozidUP
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkCUw3466883
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 01:05:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=; b=Hrw7yHuc5tg0oYn+
	mGyAT6M697k8/kQdgbi2dJXmhnMVxT/s2SmSCeUVQE0GJPTtC53XMv1YGtTlxckR
	Zu89j+YZyovKNQZ8ZIs1kZvnUL1ByV9Y5Q5d86o90+izecBnW8YkNxTas9ogGwg1
	Vp77dJEQocJ7WbertRWDxq5mTQQOYqjv6RgWOBObZ+LfTWlcAlUeaEVJoi/klnCB
	kClY7Y9bIUnj3hHopwJjOr+CVwHLM7M7xJAvC80kukFBFo3qJdwBZ3TOnLm48X3g
	FzHOiUOh3H61nxGcnCOK1HAy/vXSYCPcquNF8slzahxn7sM/gvGvHkbGmBC3C41v
	oB9udQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh90y2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:05:36 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3875074b532so38505eec.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 17:05:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796778336; x=1797383136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=ShozidUP5HwMiHEeJPsQzX6nN+IVbIvQx4VZpi6jtBdx/hr3CW1w9aGk3QDa1W+gLg
         ha2Z2rS7j92qCvoYmyO2iZpfaZk9c1tvuhiB9zKzOEQsNbXAgEWIFbZHanhbARWLHpX3
         Fwe9fx5HiQHcLvEMaw/d4QN3oIKdSd3MO5F0MuiQonFW+ll8tOl34RXlQQEfMdYvseMi
         Li1+RLC9CZKeYYEeJw9aiw3dmk+TRHlKU+2vSdlMsAkpb+AFXznkHsOfaDCZhrPq31sS
         2zDmBNMfzXzW4tI++KL4ARk2HIUidplVOex5sYo04K9sd+pCvMuRiKU4GfOS+HNPSXJ3
         MBaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778336; x=1797383136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KheulUnNlUyOwwN5mFswa+1ABb1+4hgh+1DPi1eYgY=;
        b=IQbCfcdD3APDycZPRc3GKJimvfrrDcWk7sxBHjHv2LhleBp4aiqv5Yf5S/FZdzXB2L
         twfrge/abUdKLsLEeYRhA12gLYt2bXd1SqzQ6oXhUQU8O2WuidWHmiM3M856FiKQ7AFF
         PQY3GtjlbimFjKaQJHblkz/IO5o5NJB4s2crhd6jzgF0OT5dZrYefQExLv7LF+zb0Snf
         FIN96FSE5CEhZ7Tx5sEYeiw29Dt4t4L3yC0hfAC12YaIC2rFwNcuM97hbZuuu0hQa8e4
         gwOKONu5KdxW6gcwj97OVfFlt2Gl0JbdtXOSb+67m6kexEKxcAO3Gvq7ql6g4xqbBkY3
         8EEQ==
X-Forwarded-Encrypted: i=1; AL+hErFyOuSvggg4Z2MCDED13ZKlTWgEeg9n3ysNIpBvCrSzm0XTaKK7q0958nDP3W+1OEQ30MvpIhCYjmcD@vger.kernel.org
X-Gm-Message-State: AB4q+uEY07u5BnQOhx1oKn66/Bh2ZvqJYV0/mi/ne+kTkj5HD4k9JMSg
	VYVd61HGsNEcGhTBMq5iqWLGiFdfxLI4jNkjm1ubvoIV4Qa0nmC1Diebhs4iH+Q7hxCdPRuJmE7
	3vHLibQxur3WqPLC2cgz9p7sFm2H3EFAVpCnyn4QgMk8n8YVOH9b3RbuFNish8sdy
X-Gm-Gg: AZFdTZeWkEBwqY2Ea7e35YYO9zSVIm1MPQB3qCiUyH7y8VSpW/xxcEetE5HI9LW4ynP
	Rf3rzjCjoopWHPU/xjygG3DILHnGcYUacJ1qDXBgmM1BLgeRjSuDrR2pUQOsNPZ6vEb72nuwcW0
	8SglY4Q6j9X0+LdQgFgU8/jWtCynh+M01bal22imhqDryg2v736+ZfKwe62miAZ6YlraVJluSTQ
	9fMjyxHThq6AMSJVMIY4qtw2jvVoYOw+NovF+Ndu5Ie1nuaW7xd/Ji9gDCjxDSwwUbSdziB6Q3E
	4vYgfbh6KgKTOjNpgAoQ2hFgBICIrGSFO8G3SWEQy7gCRdRzNaWdFneBWqD75iZK9xJoQHj55CV
	Wag+it8OV61Cx/dErr59+cxLNkeI+a0kAUZEicNAnxldFc8EzNcjeLlvIx2eMevtNHw4nQ+oRtP
	+2Q0cVn6nHSBv6QQmv9YuwSYABUEgGykrSDg==
X-Received: by 2002:a05:7301:fc83:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389bc938cbbmr1472042eec.0.1796778335321;
        Tue, 08 Dec 2026 17:05:35 -0800 (PST)
X-Received: by 2002:a05:7301:fc83:b0:384:cea9:a109 with SMTP id 5a478bee46e88-389bc938cbbmr1471976eec.0.1796778334639;
        Tue, 08 Dec 2026 17:05:34 -0800 (PST)
Received: from gu-dmadival-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef97905sm1812657eec.16.2026.12.08.17.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:05:34 -0800 (PST)
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 17:05:28 -0800
Subject: [PATCH v4 3/3] arm64: dts: qcom: mahua: add iris video codec node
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
Message-Id: <20261208-mahua_iris_enable-v4-3-5ad2ebd6d2a8@oss.qualcomm.com>
References: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
In-Reply-To: <20261208-mahua_iris_enable-v4-0-5ad2ebd6d2a8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796778330; l=2765;
 i=deepa.madivalara@oss.qualcomm.com; s=20250814; h=from:subject:message-id;
 bh=W+5RJI8DRq6JDaltS+rv3VzyXibPNg46h1TA5gJGFN4=;
 b=vIgk30Utp+36LZN0qDkREhEiP84IOjnTGyHsSUE2HSpUvXWftVkFqP1DZvNFjElJSPs9szcvU
 7CvTIavbioGDDvDwQOb650nO5/lo4N1XrbTm4Xr8ZATS80KE9B4OhIp
X-Developer-Key: i=deepa.madivalara@oss.qualcomm.com; a=ed25519;
 pk=MOEXgyokievn+bgpHdS6Ixh/KQYyS90z2mqIbQ822FQ=
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b18a960 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=2ggMmf_gxUOvV-BHYncA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfX+rMduONYJNB9
 TbG299RJQy3WtP612iqiLQKEURkNlL6AADq+Mjmwbxm7HIgRouqUkTkHL9nQEbaDdDT2y9E5iqs
 Pp2mF8shYNwZXJohZfx4qq63U3XWnUQ5F+mGhXvE9V7oAAn8V62Hr2EqQwtdif16pEXHGuicbmw
 P8cmo+cSlsIsf5SAzWFxDs69Q6XyT/m3zMpT2kNymexSxYaUNQvmzKbPH9qnmuC/LV11E/f9Pxo
 vsUr6aM97GFpDP4ItXmFIBAjnTrPWiROJ7bAiOJR5mTWR5U657bXNWRg2Hv2iPXXjmchLCXMZ9N
 FDkuh/FxWAYVntokDvvhXtjjiOe2Sey1SfMdrM9BGLVm5mWQG9ptNc6EoZglGatOTdOaz2jCx9N
 RgLOLwCW6iCxOVyHMp50ZtfGX7iOOs4RwdP5VQRG3jrTHgoPZfCZpyqjEHFQlgfjqF10mvXoVej
 1ioHnAjQaWaBmGfEn0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwMyBTYWx0ZWRfX4U+o+UIi553M
 6/BqzkW4lQvnb2nv2plWwZPN67+B8JZGX+uhU3JPCuNLc00AB3oqIJaC9eTPkgwj4jgrc1Rg/Gn
 CcqTYRXzOXx1HJ0j9P//UzV5r2QIZ2U=
X-Proofpoint-ORIG-GUID: LilyhTAIOabqz-w90H5Q9U4SRPPgSFMQ
X-Proofpoint-GUID: LilyhTAIOabqz-w90H5Q9U4SRPPgSFMQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090003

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

