Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725470;
	b=w1y80S+sS/6hUXmr23fTeoJBlYNau4JpG4cj5hYOtbOq7VnvQTpeTLc+SgB263alFU5T
	 nSQx1jdeW5Hl8jtGfWikIhPXuuFP+Ph3FBgwYRP/71WCMtTWsTsZchJ4wljfIVKfQ8hVn
	 rkZg+1BEbQjV2wdiUfpd1x8x/Nf5lha4nlcpX1xjctp1pi6/OxuoPk+4UzjRhJe7N5oD9
	 LMHFHrvqhhaW8C/WG1S+mLjbBf7KXxRFIVN19lccbHAO18Rv9nl8kVh4lwOTq8UAJTLwh
	 s8Gghn1M4yrGTnmIh1l+CiFkV1IauJqt/dKkRSRRLLVXghMatAFRkhAUkIVfeDBneYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725470;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AwGFWUapK5eliYtfplv3BbsNUhzs7SwV3BibtFS9F8U=;
	b=pQBrBWOt4y9WI2YLmz5Wo3+wVlE0dZFo8iNtbGbColXkTBLG6tFcXB+oDlCsuU4Q19Sf
	 0+0TvKKUtSLyWw6eQ994MeT3g5jWeg91bJFDTNWbYN//zApDb5hXrrKSZwrustXpiZSLc
	 DUpFC00HUy+zA6MaKJSHxd70TN92TL4PgmeABOSd/oObPtaQ5Xhvn4zhPDxlnwLjN5Bzd
	 9r7eXIvecBn9vD5J+Fl71iviyCrb3RGPVl5N6vThqtT19TsBEdWJX6MwLNFML9vHHVgFn
	 DyblW76tcLT1Mpxnrrlu7mUiQuiMAnOV32Deu3xxevc9h4mMAHXcBgoXFS3jndUjTtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3Dav+Fp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TdtW6N6D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E779E606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:24:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E779E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U3Dav+Fp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TdtW6N6D
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B88GcAN135904
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 10:24:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AwGFWUapK5eliYtfplv3BbsNUhzs7SwV3BibtFS9F8U=; b=U3Dav+Fp1+II8J3H
	sxtCfm3aTlY48JLFazhxNx9bNZD9peKR6ETE9RYP/zthUmshxC+K/cMU8zB/CDIT
	zKxc/VhI6zHi2/8WOqjIsfHzVImJY/oicBFTMSO0wpxPGJbvp4VQXuTuqTfaW1o6
	uaueomO25+xNUW/yUrfNVpwXCz9sx8E9NK8vwA57sKep6UAhw8txfpV/FiivA2Is
	nz49yGoy750xJmwFbYuhlwN8i/+fV78e6tprTpHx97/PBf7TYIjH5iatbp0g2ZIU
	Z/Bh+M3Cs6rUkzSWOV/2p41Np7TzJO8Humv51+LlLBx4NtLVhq9UVaSLtaP0QDVe
	UIUKyA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee890f3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 10:24:28 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5383d650f2dso83041161cf.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796725468; x=1797330268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AwGFWUapK5eliYtfplv3BbsNUhzs7SwV3BibtFS9F8U=;
        b=TdtW6N6DaWyGjLeSiXSWsZmYX1NFTx3eJXrQU4Rfo3w7DADEMifk/HKBbNAyOpwdoh
         3RFafg26TDpUC94AIwXIVDyJ7iVi3klTn49ize7CQKpt+szncTGoS23XuRIs1E56ahZD
         prwtA/tJia85yrHsJjwkp6IF+7LPeS6B66JLSy9ScQw6E+Pb2aidjFy+BE6MOCT+uZPx
         ypn7HPxuTVcSyZ4JNKJFd3QOYSsm+RQR0FebbZtHAObkhuSYcnDIi9oeN6pdWJUWHB+j
         nQ1VN3OMhtjrYsGNiESMGSdZ58DIyW8bODnVgZHMrYIu080PfRqE+B6+p1PpSTnd08Tl
         BADg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725468; x=1797330268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwGFWUapK5eliYtfplv3BbsNUhzs7SwV3BibtFS9F8U=;
        b=gMZvZsGiAp/4KPGTX/ed4fdQAhft64+r8s24WGWfEI0pbViFqpwUQ88lU+VQPoTeJi
         EpTLEla0eCMxOrgrEC7UvBUG1hRwhE4AHG/7ZSK9IsLd5N8rl16ovaVjJCiba5Sw8BuD
         993DKU/Lp/qhLS8JQhf3RdPGoQ+GymoMyZ8XdJ1BuxUDcMVskK+U1ifRkPyRiHR7aYqs
         ykxstUSJ4Ngl6eCClhe7jYMBVlfv1iatUY1Hy5tFTue04JGuaSt2/Cr6jW+mhOcp+0Ip
         z/lmc7wyqxOukGdnDmONhZDXMOXZdKJYR3ugg+jhq//8SdrGzB0M91jw69lqgM89f9hK
         sPrw==
X-Forwarded-Encrypted: i=1; AL+hErFoP9Qysg4K6AFDr2r7ENbI+V/mIsQ89VQi26N5rAJ+j7jpM2cwqphDpw+JLoO5r1D61YnU7f4JzAY9@vger.kernel.org
X-Gm-Message-State: APuU4Z+m2v5e88PIIAt0/5nCUyIFQMMxEDXqpiTGLaHo/wI1A+QhijHQ
	IeMFKljUkmydbAsosL0UYqIKGpBZREFGapyzNgenxgo1m8yY4Bn03s5k80fF41Sybu9n5oQ9rKw
	rvPsLhtLb31bg2CTdKyXBKuCRe4V2B0NetNaooM90iwcb4cOQ29njhxmgd5rXx89A
X-Gm-Gg: AZFdTZcpAI3u+EAwn54/NHKC4yFyMS880eYM3SYuw5q5H1LwLVgvIxVif9gv4CUBYIC
	YXlUh0VWhiCFosRtUQR6gG0rYbmAnwOxd/wQxIq11TPwgh78KtoipVXFg4OVwEIJJLZq1ru4d8U
	A56GlGWcepDUnjNxyX6PNaDMU1eQro3ROrTbSvyhaUYMJNpBjEcD0hWj62JxQMqrA1SLPl7JjL2
	NZhHu3JZRi4theze8JTaWFx/N8nU1QpfaBgxb5oQPTfdKanBz6T2qd41F7SA2NcI49a5pWDZAhS
	tN308kOxeXlsyVkZ+XSyfuXI1lMfZAAvu6XxpmP8urfbWQK31eVWqBM8R2VglAG89f0AzG0ZCzs
	NPjKcT5/T5N/4zWeKDSuUAfAl//Q9XcE9ZLfhe/we+dxo1hD4Jvbq12nfWbHdKCVF4nzsZPjr67
	NGD595JLDcaUCt8rd91K3BJyA0f5AEUBBW8CFRkIkgmQ==
X-Received: by 2002:a05:622a:2586:b0:55d:2e70:a950 with SMTP id d75a77b69052e-55e38d6756fmr179469691cf.45.1796725468160;
        Tue, 08 Dec 2026 02:24:28 -0800 (PST)
X-Received: by 2002:a05:622a:2586:b0:55d:2e70:a950 with SMTP id d75a77b69052e-55e38d6756fmr179469461cf.45.1796725467664;
        Tue, 08 Dec 2026 02:24:27 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e056386fsm111389676d6.12.2026.12.08.02.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:24:27 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 18:23:52 +0800
Subject: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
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
Message-Id: <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796725451; l=10752;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=2wbrSKCdJK6PQZWVxq8WX1t4S+7Rg1blPXZVPffC6xI=;
 b=LBfbYeKyZcXPuG/aJCcJcEzqjFlkf2mWcbZllfL6wgvNjpwtYJ6tMjUqFw2RcLQUl+JfIWeFc
 6bpI+f+EG+xAk4lhNnekezOXvttTpVR+l+EwBB8lxhjzLWunkuxgaPT
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-GUID: 3mFGP5n6k0M2rwijHLWT2bDYVBC0cbua
X-Proofpoint-ORIG-GUID: 3mFGP5n6k0M2rwijHLWT2bDYVBC0cbua
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX66Qa2oDabHEg
 zvxdwk9vnRPt4nwO5VjNnx4jq5VYvU7d2LlvnL6aVSrN92Qp4OYmmoATdh8YR9Bnz9jwWq3ozFi
 bb8YOivqCFVSKWClU3kWceidVspdRxR99YnCKGIugWeJT1aVtj8qVKI+ygFJXOHSCC//by2CwU/
 uavvHNN0GAoE7D1VEhZwWvGBHMEbnYBTaLxcanT1+ehRkvt+o3KS7/F5hbkmzVeDETAaLTi+sMc
 Lhwef0YG6uOLyE4uTF6zzBfeBl4gK/xqIbEqay0WCHDcJh+rDtGA5hiXsrG6XOsmlw6yJQ2oGI2
 k0v6HnSq61c8VVIpoV0j/CCqu+UQFhMfueJOYwNtO8nBa2Agea3/vJoUDtNwrk3Ub92QxNNpHfV
 nnAkqcKFbSO6LWbqjLcktUi40Izcv8xIxpm8lBrHL0HG5wlZnz9nLMtegDqNx7rNzSbadp3RLtR
 ViHGy4m1Cm4fTB2ZJqQ==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b17dadc cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=cJQu3AM_1Rv6d0ql-80A:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNCBTYWx0ZWRfX3Gtswr4KEK9j
 j/Kk96CAqA2Un8MwYeg3EuiLK337/WEi99reOUtKlBXxbk/dRYRoE197/IWl3eiAKS5wQx2UgPt
 MJ1A7pDaPywJ97hV3Y55DNUSIcc2yDA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080034

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Add dtsi to describe the x1e80100 CAMSS block

4 x CSIPHY
3 x TPG
2 x CSID
2 x CSID Lite
2 x IFE
2 x IFE Lite

Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
[wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa.dtsi | 370 ++++++++++++++++++++++++++++++++++++
 1 file changed, 370 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
index bccc5781a76a5983c44a174d71e17d2ab848bbff..d941c1086c47b209dd87da1c16a61f0e676c2ea6 100644
--- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
@@ -668,6 +668,50 @@ smem_mem: smem@ffe00000 {
 		};
 	};
 
+	csiphy_mxc_opp_table: opp-table-mxc {
+		compatible = "operating-points-v2";
+
+		opp-300000000 {
+			opp-hz = /bits/ 64 <300000000>;
+			required-opps = <&rpmhpd_opp_low_svs_d1>,
+					<&rpmhpd_opp_low_svs_d1>;
+		};
+
+		opp-400000000 {
+			opp-hz = /bits/ 64 <400000000>;
+			required-opps = <&rpmhpd_opp_low_svs>,
+					<&rpmhpd_opp_low_svs>;
+		};
+
+		opp-480000000 {
+			opp-hz = /bits/ 64 <480000000>;
+			required-opps = <&rpmhpd_opp_low_svs>,
+					<&rpmhpd_opp_low_svs>;
+		};
+	};
+
+	csiphy_mxa_opp_table: opp-table-mxa {
+		compatible = "operating-points-v2";
+
+		opp-300000000 {
+			opp-hz = /bits/ 64 <300000000>;
+			required-opps = <&rpmhpd_opp_low_svs_d1>,
+					<&rpmhpd_opp_low_svs_d1>;
+		};
+
+		opp-400000000 {
+			opp-hz = /bits/ 64 <400000000>;
+			required-opps = <&rpmhpd_opp_low_svs>,
+					<&rpmhpd_opp_low_svs_d1>;
+		};
+
+		opp-480000000 {
+			opp-hz = /bits/ 64 <480000000>;
+			required-opps = <&rpmhpd_opp_low_svs>,
+					<&rpmhpd_opp_low_svs_d1>;
+		};
+	};
+
 	qup_opp_table_100mhz: opp-table-qup100mhz {
 		compatible = "operating-points-v2";
 
@@ -5823,6 +5867,332 @@ cci1_i2c1: i2c-bus@1 {
 			};
 		};
 
+		camss: isp@acb7000 {
+			compatible = "qcom,x1e80100-camss";
+
+			reg = <0 0x0acb7000 0 0x2000>,
+			      <0 0x0acb9000 0 0x2000>,
+			      <0 0x0acbb000 0 0x2000>,
+			      <0 0x0acc6000 0 0x1000>,
+			      <0 0x0acca000 0 0x1000>,
+			      <0 0x0acb6000 0 0x1000>,
+			      <0 0x0ace4000 0 0x2000>,
+			      <0 0x0ace6000 0 0x2000>,
+			      <0 0x0ace8000 0 0x2000>,
+			      <0 0x0acec000 0 0x2000>,
+			      <0 0x0acf6000 0 0x1000>,
+			      <0 0x0acf7000 0 0x1000>,
+			      <0 0x0acf8000 0 0x1000>,
+			      <0 0x0ac62000 0 0xf000>,
+			      <0 0x0ac71000 0 0xf000>,
+			      <0 0x0acc7000 0 0x2000>,
+			      <0 0x0accb000 0 0x2000>;
+			reg-names = "csid0",
+				    "csid1",
+				    "csid2",
+				    "csid_lite0",
+				    "csid_lite1",
+				    "csid_wrapper",
+				    "csiphy0",
+				    "csiphy1",
+				    "csiphy2",
+				    "csiphy4",
+				    "csitpg0",
+				    "csitpg1",
+				    "csitpg2",
+				    "vfe0",
+				    "vfe1",
+				    "vfe_lite0",
+				    "vfe_lite1";
+
+			clocks = <&camcc CAM_CC_CAMNOC_AXI_NRT_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_RT_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CPAS_FAST_AHB_CLK>,
+				 <&camcc CAM_CC_CPAS_IFE_0_CLK>,
+				 <&camcc CAM_CC_CPAS_IFE_1_CLK>,
+				 <&camcc CAM_CC_CPAS_IFE_LITE_CLK>,
+				 <&camcc CAM_CC_CPHY_RX_CLK_SRC>,
+				 <&camcc CAM_CC_CSID_CLK>,
+				 <&camcc CAM_CC_CSID_CSIPHY_RX_CLK>,
+				 <&camcc CAM_CC_CSIPHY0_CLK>,
+				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSIPHY1_CLK>,
+				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSIPHY2_CLK>,
+				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CSIPHY4_CLK>,
+				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_IFE_0_CLK>,
+				 <&camcc CAM_CC_IFE_0_FAST_AHB_CLK>,
+				 <&camcc CAM_CC_IFE_1_CLK>,
+				 <&camcc CAM_CC_IFE_1_FAST_AHB_CLK>,
+				 <&camcc CAM_CC_IFE_LITE_CLK>,
+				 <&camcc CAM_CC_IFE_LITE_AHB_CLK>,
+				 <&camcc CAM_CC_IFE_LITE_CPHY_RX_CLK>,
+				 <&camcc CAM_CC_IFE_LITE_CSID_CLK>;
+			clock-names = "camnoc_nrt_axi",
+				      "camnoc_rt_axi",
+				      "core_ahb",
+				      "cpas_ahb",
+				      "cpas_fast_ahb",
+				      "cpas_vfe0",
+				      "cpas_vfe1",
+				      "cpas_vfe_lite",
+				      "cphy_rx_clk_src",
+				      "csid",
+				      "csid_csiphy_rx",
+				      "csiphy0",
+				      "csiphy0_timer",
+				      "csiphy1",
+				      "csiphy1_timer",
+				      "csiphy2",
+				      "csiphy2_timer",
+				      "csiphy4",
+				      "csiphy4_timer",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "vfe0",
+				      "vfe0_fast_ahb",
+				      "vfe1",
+				      "vfe1_fast_ahb",
+				      "vfe_lite",
+				      "vfe_lite_ahb",
+				      "vfe_lite_cphy_rx",
+				      "vfe_lite_csid";
+
+			interrupts = <GIC_SPI 464 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 466 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 431 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 468 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 359 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 477 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 478 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 479 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 122 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 465 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 467 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 469 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 360 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "csid0",
+					  "csid1",
+					  "csid2",
+					  "csid_lite0",
+					  "csid_lite1",
+					  "csiphy0",
+					  "csiphy1",
+					  "csiphy2",
+					  "csiphy4",
+					  "vfe0",
+					  "vfe1",
+					  "vfe_lite0",
+					  "vfe_lite1";
+
+			interconnects = <&gem_noc MASTER_APPSS_PROC QCOM_ICC_TAG_ACTIVE_ONLY
+					 &config_noc SLAVE_CAMERA_CFG QCOM_ICC_TAG_ACTIVE_ONLY>,
+					<&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_SF QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
+					<&mmss_noc MASTER_CAMNOC_ICP QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+			interconnect-names = "ahb",
+					     "hf_mnoc",
+					     "sf_mnoc",
+					     "sf_icp_mnoc";
+
+			iommus = <&apps_smmu 0x800 0x60>,
+				 <&apps_smmu 0x820 0x60>,
+				 <&apps_smmu 0x840 0x60>,
+				 <&apps_smmu 0x860 0x60>,
+				 <&apps_smmu 0x18a0 0x0>;
+
+			power-domains = <&camcc CAM_CC_IFE_0_GDSC>,
+					<&camcc CAM_CC_IFE_1_GDSC>,
+					<&camcc CAM_CC_TITAN_TOP_GDSC>;
+			power-domain-names = "ife0",
+					     "ife1",
+					     "top";
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				camss_csiphy0_in_port: port@0 {
+					reg = <0>;
+				};
+
+				camss_csiphy1_in_port: port@1 {
+					reg = <1>;
+				};
+
+				camss_csiphy2_in_port: port@2 {
+					reg = <2>;
+				};
+
+				camss_csiphy4_in_port: port@3 {
+					reg = <3>;
+				};
+			};
+		};
+
+		csiphy0: phy@ace4000 {
+			compatible = "qcom,x1e80100-csi2-phy";
+			reg = <0 0x0ace4000 0 0x2000>;
+
+			clocks = <&camcc CAM_CC_CSIPHY0_CLK>,
+				 <&camcc CAM_CC_CSI0PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>;
+			clock-names = "core",
+				      "timer",
+				      "ahb";
+
+			operating-points-v2 = <&csiphy_mxc_opp_table>;
+
+			interrupts = <GIC_SPI 477 IRQ_TYPE_EDGE_RISING>;
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MXC>;
+			power-domain-names = "top",
+					     "mmcx",
+					     "mx";
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				csiphy0_in_port: port@0 {
+					reg = <0>;
+				};
+
+				csiphy0_out_port: port@1 {
+					reg = <1>;
+				};
+			};
+		};
+
+		csiphy1: phy@ace6000 {
+			compatible = "qcom,x1e80100-csi2-phy";
+			reg = <0 0x0ace6000 0 0x2000>;
+
+			clocks = <&camcc CAM_CC_CSIPHY1_CLK>,
+				 <&camcc CAM_CC_CSI1PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>;
+			clock-names = "core",
+				      "timer",
+				      "ahb";
+
+			operating-points-v2 = <&csiphy_mxc_opp_table>;
+
+			interrupts = <GIC_SPI 478 IRQ_TYPE_EDGE_RISING>;
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MXC>;
+			power-domain-names = "top",
+					     "mmcx",
+					     "mx";
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				csiphy1_in_port: port@0 {
+					reg = <0>;
+				};
+
+				csiphy1_out_port: port@1 {
+					reg = <1>;
+				};
+			};
+		};
+
+		csiphy2: phy@ace8000 {
+			compatible = "qcom,x1e80100-csi2-phy";
+			reg = <0 0x0ace8000 0 0x2000>;
+
+			clocks = <&camcc CAM_CC_CSIPHY2_CLK>,
+				 <&camcc CAM_CC_CSI2PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>;
+			clock-names = "core",
+				      "timer",
+				      "ahb";
+
+			operating-points-v2 = <&csiphy_mxc_opp_table>;
+
+			interrupts = <GIC_SPI 479 IRQ_TYPE_EDGE_RISING>;
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MXC>;
+			power-domain-names = "top",
+					     "mmcx",
+					     "mx";
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				csiphy2_in_port: port@0 {
+					reg = <0>;
+				};
+
+				csiphy2_out_port: port@1 {
+					reg = <1>;
+				};
+			};
+		};
+
+		csiphy4: phy@acec000 {
+			compatible = "qcom,x1e80100-csi2-phy";
+			reg = <0 0x0acec000 0 0x2000>;
+
+			clocks = <&camcc CAM_CC_CSIPHY4_CLK>,
+				 <&camcc CAM_CC_CSI4PHYTIMER_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>;
+			clock-names = "core",
+				      "timer",
+				      "ahb";
+
+			operating-points-v2 = <&csiphy_mxa_opp_table>;
+
+			interrupts = <GIC_SPI 122 IRQ_TYPE_EDGE_RISING>;
+
+			power-domains = <&camcc CAM_CC_TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>,
+					<&rpmhpd RPMHPD_MX>;
+			power-domain-names = "top",
+					     "mmcx",
+					     "mx";
+
+			status = "disabled";
+
+			ports {
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				csiphy4_in_port: port@0 {
+					reg = <0>;
+				};
+
+				csiphy4_out_port: port@1 {
+					reg = <1>;
+				};
+			};
+		};
+
 		camcc: clock-controller@ade0000 {
 			compatible = "qcom,x1e80100-camcc";
 			reg = <0x0 0x0ade0000 0x0 0x20000>;

-- 
2.34.1

