Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035818;
	b=Zx3MoT+uML/dtewNu7EXBWd/LHkFy/tC2BYl8i48FMNHKEvCnris+KM15D3e961x7/0f
	 b2dBwkgc2WomkAqjhT6XnnRWMtxD7zQPisjOZJp7clMXoDbdf2497zeep1stpchrLpbE2
	 h+4BcHPQKkpZA7Kf9j3hakFLsBLe3QE3nKUSW4ufUV5sGOnt8iKzGZvW0NBApC1e5O7kv
	 O6tF3DeFLFMRA3HEVWk2K0Ny0nwuH+4em+I8lK0kNlJ8SncmeaYsOjQGNFrn4/VziZ9cy
	 ePhphpOfWdYbmF719DKpU3nDGi2uIhfjC74Uy5MW4Cchm3L4F5mZ9FrqbYm3k/MhRRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035818;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
	b=f+Br6f3AG1cIlp2FxBUSEUVAiAZRvcscH+DFRpz0vVpbDNLDZF6Hg/FtO3dw/us8ifWO
	 nR7EH0J/PW1SpZzmFqsuro5IRbfELjRWHF+g3ODdVFxpcBFlEQrTtFde5LMnItxUnuqvL
	 j7PzmuqkTqO8lMbaxzEFqiaEzcRW8abt7QCRzWRRWsdzB3ZNJAry1Omo2m+ELsHF9ldm6
	 gftbqSlekr3iTomqgsDGpPvjtPRt65wBESU4FEemes/8LVAj3YbxCwe7OKZaM+4QjW5Kd
	 nFKU0YjdseMbeCcWrJhqRcObIIr/GBGAiBlPz/q0QOc1q3pUZujN7UPcnGlhhOp1cvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKEPtWzg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0R0uHRE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7C5606A687
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:50:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC7C5606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FKEPtWzg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j0R0uHRE
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V9Eg367291
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:50:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=bI6ykgyTSlb
	UtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=; b=FKEPtWzgRLC5NHTFtdHKFzjiA/y
	mLBx3KOVjHaDi7GbwsCatM+f6dB1I9sae3PWOtbqUZG2TxM5kCnGjwToV5KIGkGg
	mBaKp6Yfkr0I8SWoq/bZrQSN5vxn+HzgpPKuZBKX2wC/tSE7dvmxwtxzLwQyt7Y1
	Zug/TmKrLz6iiinE7MabFlXeDW3mXQUSFEgPM62mefNhAxujHXoqCjNMElih5RbJ
	K4Ar8XwfD0WKF5wXhbQdVMvXTDVjMf5rXtmpSlWe5p5FsvKZqGq/Kp8q1B2NA6h4
	0iB8WVsIYYy+u8qdlOVvh1yE2LEK7xdGU0d0IoKGDb8/kzmw0s0goWMvDDQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1sqc6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:50:16 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5364f562140so190756821cf.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 02:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035816; x=1796640616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
        b=j0R0uHRE6XPziYLjtkHNUKKoz8SYOAQE8GtUmuOGBHWcJNFwmqoMDUx8TXyzgsgO3i
         tw3SMnrY6SUgPfqc8duAcP0wihV55QTcrFaEsy6nJGRdZPEupolU5c/ronI5z1H4S7+h
         UorLJjhJo4C4C1ggmWT4qvVrnp4riJ527OguUDGrPh0WXuvg2H9PVD3PaA1NQyYjP+zH
         n/b9uxNw6DMT7o+3B4rfjh6bmlm+O5LA5pukYF38BuxvN8HHiPC/e+iw+jevqVpvNhEc
         l10vAhfoO/TxVFgFMKJsvHSz811JKSFfY0eiHKqKdRAw1KCb10RtUtDus4Jr70J7FRee
         /4xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035816; x=1796640616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bI6ykgyTSlbUtpcwMJG4rdTyTtcmAsadzbdIrWsNPzQ=;
        b=FxogVzZs+C4K6UCbp3OUzZfCwsoW00FH+uJ8s/YgbJDdKeHKdH2CcicwS7EEHBL8Ud
         EYOHr5J2PT9CHQVzk5yjEJwTQeEpCdbDcmZwHEk/cFUgh15x2spzwOXm5IeOg1sudmeI
         8y2XRiTxQchBfdArCnlpGWDUw5UY4mbRiN3bE+tjUi9sILLSNB9V95yFbIkee/jWrcJ4
         XLEjp0e7SlUcpV1KKRhltElbDpXW6DURvC2RHTn2sVvGk6Q/fGHjU+P6Xmmde/t+uxyd
         g5MA9aVesO+6nma32P7jAOrjw5eJ5/0K3sO83gjgxMuiEyZS93UHKV/8eTATHnv5WwXn
         5mcw==
X-Forwarded-Encrypted: i=1; AL+hErFSzHHXXSZknyTEXx2RsdRUnir+wkowfyY9Omu98OKX4sh5ZJTmZCOa+fPUG/bM26mQHsmdtq0LotBo@vger.kernel.org
X-Gm-Message-State: APuU4Z8ASKg7uPi3IBE2BDFeu0TlhANqPLt2A+evdPLwwUq6ckLp24Aj
	agzxDjenxFfYcKdSTUncSpml9v4I628cNowVfWnJhl6oSuLf8Iw8rphevkNo55Q1wVLK+uS8sGD
	wxhaf2+tAPV4JzasEo4Bmqxq9P/s66qnzci9g7Amxh/xCasEekY0wWuqC4T3KJWqA
X-Gm-Gg: AZFdTZf2y/I2wQ3Lz1cwuwbNRUEHboo5gKb1kiKXKCD2AjNwfGdEEb66kDwzixkkHGK
	sKpYf7EIlZ2XfzE74Qbl9Z1maQLKZNQ6iXYL5TgIwydbhTb9Ixu9HaTkjKhfgZNgMwOwjpAhQo7
	AFt0gqkAT4VMtpfW9A2lFQ+/4Aa8o7C0pY0xA52BgMHEbpyWq2+lAzvLvZupK8+tUVB7lBBFBVK
	/OJBmjiV923ujCr7sBqKcKkqL/kbx1cIsOak3MKijuCktT6SYoLWrvo/R9eAcAE+PQpty+4lLrY
	6o4rU1bqk1Au9isUWW+0AoGgJVlGqZ0z5AnqIt4iX+ReRfIRt6DvXWq5cxYaXYNH+OPlDh1E5Ic
	U9+b4ed75NmPPe+5/y31kbS9OTz3pihlLiPMaHlzEK28ngcFIO3Mwed+mjEdjHefTe71JQe6uhg
	==
X-Received: by 2002:a05:622a:420b:b0:536:6c22:e340 with SMTP id d75a77b69052e-55d6fcfd016mr618860031cf.23.1796035816193;
        Mon, 30 Nov 2026 02:50:16 -0800 (PST)
X-Received: by 2002:a05:622a:420b:b0:536:6c22:e340 with SMTP id d75a77b69052e-55d6fcfd016mr618859801cf.23.1796035815821;
        Mon, 30 Nov 2026 02:50:15 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88442693sm845401435e9.1.2026.11.30.02.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:50:15 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, bod@kernel.org, linux-pm@vger.kernel.org,
        linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 08/10] arm64: dts: qcom: sm8250: add the Titan camera NoC node
Date: Mon, 30 Nov 2026 12:49:53 +0200
Message-Id: <20261130104955.1288089-9-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d54e8 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=ZJnJxNgLRSob-3d0ZNgA:9 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: hko_Cv50R6rMIXcW94ByShVO_6FIs9Mg
X-Proofpoint-GUID: hko_Cv50R6rMIXcW94ByShVO_6FIs9Mg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX4FOKDIsdh2If
 gDALcWQgZNGpOzUPXhjn2hIGvrI0k3bhfElm/BlEFHasRsnfZXMHP5z6FjGgPvj7Ffcav6y6Xf8
 pHdvBZXuN0DwG7poZKj/nelk/JCP/J382TZQsQSOHGFZYvkQe9MRii8SC/AptSuhMDut2naP4t1
 Pf1OQ+QU32KQ1UvurvuNUMf2sOTmTiijdLqUBWoReUh2S2cdO0775YQDH8v/4R1BBfY2TC352Ah
 MAxXaJzJReo99cSz0g3vSBhMQ+yLKLjbFro4vKqZuiaUEo9LksQ7cRGFTWVJTKStca+filDfsET
 NYrafwnTxnstlxv9Hzujk7QqeM6apGKG515AuxXWhxpl7uVi8eq//rmtCKAM/N6oqNNNDmcMlx/
 NMf1YMCfrXhwEDrDllc2ETlNTlS1ACEgOM4ZLxY91gxsAxODhxRAtR6DXHDj6alWHH4ZJuGPwWX
 1Dkin7Ia5PA+yvu4bCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1P4jaJzc08/M
 lNyhF0O9WZgw1FnKFLRBdtlFje57j7X69tO4j5grTTC8qeEK+ze6S2AdAKjDgMSZxgmokCz+jlT
 IUnjB9OVZVMy2ECgl6YUwrc2wvW2ylM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Add the Titan camera NoC node. It registers the camera NoC
interconnect provider, so the camera clients can vote bandwidth on
their camera NoC ports and on the camera AHB node.

Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8250.dtsi | 49 ++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250.dtsi b/arch/arm64/boot/dts/qcom/sm8250.dtsi
index 992284e64d38..798aaa39eb33 100644
--- a/arch/arm64/boot/dts/qcom/sm8250.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8250.dtsi
@@ -4407,6 +4407,55 @@ videocc: clock-controller@abf0000 {
 			#power-domain-cells = <1>;
 		};
 
+		camnoc: interconnect@ac42000 {
+			compatible = "qcom,sm8250-cam-icc";
+			reg = <0 0x0ac42000 0 0x8000>;
+
+			interrupts = <GIC_SPI 459 IRQ_TYPE_EDGE_RISING>;
+
+			clocks = <&gcc GCC_CAMERA_AHB_CLK>,
+				 <&gcc GCC_CAMERA_HF_AXI_CLK>,
+				 <&gcc GCC_CAMERA_SF_AXI_CLK>,
+				 <&camcc CAM_CC_SLOW_AHB_CLK_SRC>,
+				 <&camcc CAM_CC_CPAS_AHB_CLK>,
+				 <&camcc CAM_CC_CORE_AHB_CLK>,
+				 <&camcc CAM_CC_CAMNOC_AXI_CLK>;
+			clock-names = "iface",
+				      "gcc_axi_hf",
+				      "gcc_axi_sf",
+				      "slow_ahb_src",
+				      "cpas_ahb",
+				      "core_ahb",
+				      "camnoc_axi";
+
+			power-domains = <&camcc TITAN_TOP_GDSC>,
+					<&rpmhpd RPMHPD_MMCX>;
+			power-domain-names = "top", "mmcx";
+
+			operating-points-v2 = <&camnoc_opp_table>;
+
+			interconnects = <&gem_noc MASTER_AMPSS_M0 0 &config_noc SLAVE_CAMERA_CFG 0>,
+					<&mmss_noc MASTER_CAMNOC_HF 0 &mc_virt SLAVE_EBI_CH0 0>,
+					<&mmss_noc MASTER_CAMNOC_SF 0 &mc_virt SLAVE_EBI_CH0 0>;
+			interconnect-names = "cfg", "hf", "sf";
+
+			#interconnect-cells = <2>;
+
+			camnoc_opp_table: opp-table {
+				compatible = "operating-points-v2";
+
+				opp-300000000 {
+					opp-hz = /bits/ 64 <300000000>;
+					required-opps = <&rpmhpd_opp_low_svs>;
+				};
+
+				opp-400000000 {
+					opp-hz = /bits/ 64 <400000000>;
+					required-opps = <&rpmhpd_opp_svs>;
+				};
+			};
+		};
+
 		cci0: cci@ac4f000 {
 			compatible = "qcom,sm8250-cci", "qcom,msm8996-cci";
 			#address-cells = <1>;
-- 
2.25.1

