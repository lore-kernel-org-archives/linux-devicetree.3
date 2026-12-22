Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954518;
	b=2qX1WwgUt7Z/fIg9I+2Yrp0tjlEBanqHUq1ryb1+4x7BcPL5Qgv/oCKzNCYY4TDnXpsz
	 1hpTzYkhRGPvqDbjonz5VLq1ZiMX71XYFquoiaxuRkVdjcCBBx5xD5YsiAMLKjGLRUtVN
	 /krTThksKN8wM69TpiuG74ZWjQ/kzwL//hMhY7tKaElG8poleX7kZ3+xt1Q/9uQHNybqh
	 c48JAg46qTKndvsGzs2kmqS3Hu9ErulUhEdygsSgkySS+YH8BQfQW/tMMfwgTd7T1e0uy
	 k38xSYY6M6csmDNb6Xe8DBP6EbYc9sCtbRG0ZMDKYIki1rd29ZzNTEh9Qi4Cc9iB7lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
	b=OVD5/GoJGP2dAKvYFwstUUPMNzxISWZwSBgjvlrkm9lIZknlJ3q5FcSvv6MND/bcGSHk
	 S7cZwQaE88CwmdVxInT2oXgA2J4TP3cJuFXSt37KSpdmVGNXdV4AmJxe0JGCQ/7s6tmvp
	 Ja2zbe+z9C2cQQlEg8PXPkbL1Llqls4JHYaHvpRQOO9nSudDAX7U0T5zOcrCf4u3QuII3
	 uevmT6BBebq808IcXgETvfPRVEm3R+EqtF0fm4wLC33wguMGRjXtw/5Py85GXwrmYkRE3
	 Pf6mrgkvYHd+4giIBJeNUBCzaaKbzALxg5Y/deseiI9hUol4nA2nAA6s4/CA1uDbS6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxxexfS6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NE46AfPf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964BD606A6BD
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 964BD606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LxxexfS6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NE46AfPf
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6NEN3584557
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=; b=LxxexfS6fdO2ftWY
	KsNNIPfvebwUKJZI5D1wbtRsUb35h3x0khyNg75OMpVFdP8iB+oHUfdRGDQSJcAm
	mflq2P26eoeL0Ds4bIviPk3yu60i5QWFvPwTCex79EjgKRK9j0WKXP6aLD+OLgGQ
	Oxe2d3JNv19royuC3Z7I4TLI566YyzW1HMoz/DqqsiOi4VbyNLDTjAVbzV9K1aPN
	J1Gji8i1eot3obcHL2G+ZxuXQFvpdtxuzfxY+sJvsDEZI+eJqTn4wQFeIwFOgZ53
	m7AWLWjl+iTgn5KwJbA5JTU7dMtt50bUs2YbUiNrsqzx0ZyDwvLUS9jzvq/gBu5/
	Hj0vRA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb0556-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 15:48:36 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95306fbeb58so221563685a.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 07:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954516; x=1798559316; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
        b=NE46AfPfZVcCpERIa6FH5I6SH2FSeZym2BLbiO1cxlpIzUwY97PSw9ZCxDLWkMsMkc
         +FZ1BLczzOeeSTL3tnERYmKc1UHG/oJV4qiHtcsjuI2pe3maOEoRfIAhjw/HLYHIgBn1
         dvKJpIRZ5dOQlftSwSESuA+a634K9gaG5gaDE/AU9ffZsVVxN5oYBWrkPZPOZoLL69WY
         4YtbffEWEY+eGXNkVG7EJmGzB99tmsGMn315BP+eeHyxQtoxJ6DZ7uVYPXbVhSZR07bx
         Urux82gfWNEOJzXZSLQq7grJaYHV83wXihRX5vbYI+ztrJcaFc3fkbVdmVVF3csiaADz
         1hZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954516; x=1798559316;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0XxPpFSIaXPNuDEl+2QIiix83jmfacVDgje8DUmymDM=;
        b=UCvVXpeFRWe9hbp65BPfTLJQIw/Rj1NUSKcF7Ya5txfSrPhJNjjkMF0wDWOS4v+Ay6
         4DPD6zhi1n9JaWNUu8B/2ES9xl6b7LM7StjlGBd552mwfH+oUTUbAv6hMBoc7eXl2Ad0
         bVfvGbfOlI0AgLLauEBH5OI3i7G0FS21iOL1xSxCOoqT5LJJVT2Q74szZdeBRycklpz0
         Pg7jPAW/zDkQPm4/wI7x/3+FroRFBM50t1+HgoaV2ryaopCCWp/2O+2CWocgb5pjb1gh
         Jc2bi3zbxDKDTdnTiHjVhtMJRh2SurdwzGJE4PXnGoa0Xmwx+ZyXXdNNxYetpWuoH9Mt
         Bo8Q==
X-Forwarded-Encrypted: i=1; AL+hErFXeYlunzQ21bPIN3NDsS68qw7DocVfcSsPNf+Ng64TH97DEClgi6t7zxPD3OwX17sD7VIMaxx6ZQTu@vger.kernel.org
X-Gm-Message-State: AB4q+uHWEQ1KQgKdfcM7dll302P+F+AIDcWwmd2Hd/sHlvdToKN4aoRe
	C0DL/uEfkO06uU4ZYsCUT4+r98ta4qHhKRtwsLmWLG0syOb1syOZIyL/rlZmdsG9Y6MM/5wl/sF
	MpA/8aM3g2Ya3R3HFiNjvt8JBb3EFwAWePrVj+ePmq5LKYzvEVV2fRUlyZXge83BS
X-Gm-Gg: AZFdTZcs7bK3qKWr4J55RS9ciECBIRu/TMtEejIlg4TzuaGUd7+mF7wY8/xb/Sj6kTv
	HnJ9Ibxp+a27bdpFe0pkS4jYVFJK86gX2xRDr+GAOP1mLoDJNrjFcFTPz6PzO4tiKntXY/fxl3V
	Z+Agg7eHnKKvDnSANggR5deXikD6/h+F6G1F41twS4R+dKfRZkLhu3RkPeoL8hrzWYfgFVgvl3G
	BriRJQskO/TCzaN6t8H1wAIxa2foBHY9lK9rakfY6WkkL13guC0eXi7X4dFfIEt6MVwOH6tGGlt
	nyKDog1318OLlurzcsSCjQY/JAHb3bYZIRKos9xpGMQ3RCoByMZMlV7Djk8t15I5aDsptfbRQc5
	4d7eaGIDarA1B0CDMB1DYkd6GOU26NNldjEYlFq2WrUWtQ8UniRc4r4iMKOesTeuYs5immaJT5J
	edaV58T87nISpAPtT27RxWCYqFNGw6jYtzDGE26vkte05/C/GpbuZozFpYH9o6EjIJPFjuRbpkn
	TFYU7UMkWLp+A==
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr420582285a.1.1797954515630;
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
X-Received: by 2002:a05:620a:4109:b0:94c:919f:7867 with SMTP id af79cd13be357-95627c1ecbdmr420576485a.1.1797954515106;
        Tue, 22 Dec 2026 07:48:35 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:34 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:26 +0100
Subject: [PATCH v15 6/8] arm64: dts: qcom: agatti: Add OPE node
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
Message-Id: <20261222-camss-isp-ope-v15-6-ad8c9aa52cef@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-GUID: vIvkyV08iDYlOmYUhZEH3FPmFZuFwH3G
X-Proofpoint-ORIG-GUID: vIvkyV08iDYlOmYUhZEH3FPmFZuFwH3G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfXyrX1VT/VFSgP
 NKd+7bouMUjcdByN1ZT2C6a8bNvXOvrfdp5AqlGRLGRPF7qh7NEA4Kn2vCW7bjDvc/DRXzkSvAX
 KYoT+37AltswdepGcRsh/3DALEsKTcA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX+La3CwO2XWAB
 PzsJcDsap9DhIKr8fwM1+W3uTrBjS8R2SN4cwCElmYf4/4KFeU4yhMLDNBW8m6f8Kjx5WM3pzfE
 VAfWImhLfV1B5DtCYC+PvbTLDYMY/Ms4F6C1lIK45xBtvvfdG74D1+Cu8sZhRRAPuOrybbicFp6
 fkIfW7wdWnVlQ32/I7KyRQB201yTQk1aC0CThJFGsLRAsYlnqe3Z+wnEenGqHTI2h712ZQYQMoy
 XtvzQPEV+qZI3JdNHeF3oYnb/Jrm3Z1doiTLM+NiLwXeCFT7Eb+xdGsHYR9Bkn0lBpUQxIuXYtb
 CE9WmiCbBjM8ttq6L9eWxrKl4bt0jEidkq8+btAVoJfQHVRQUgKdnXkoNV0jolGQDWAZ4SVzbY2
 N9jwR+jojsTbM0/dL5tvAOhTImr+8zv0YrzT2m7nBCMpYeWiE0W2NPd0ZlqjYizdtG9luOdg6dM
 b+i7a6HD/rayOwUhHaQ==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2a9bd4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=1BEw5LmG3YzgyHxDt7YA:9 a=_whCzp9ykyTPiyYt:21 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220046

Add the Offline Processing Engine (OPE) device tree node for the
Agatti platform (QCM2290). The node describes the six register
regions (cdm, top, qos, pipeline, bus_read, bus_write), clocks,
interrupt, interconnects, IOMMU mappings, and OPP table.

OPE is a memory-to-memory block with no board-level dependencies, so
the node is left enabled for all Agatti boards.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/agatti.dtsi | 76 ++++++++++++++++++++++++++++++++++++
 1 file changed, 76 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/agatti.dtsi b/arch/arm64/boot/dts/qcom/agatti.dtsi
index 5c45a644b270..35301002ab30 100644
--- a/arch/arm64/boot/dts/qcom/agatti.dtsi
+++ b/arch/arm64/boot/dts/qcom/agatti.dtsi
@@ -2061,6 +2061,82 @@ port@1 {
 			};
 		};
 
+		isp_ope: isp@5c42000 {
+			compatible = "qcom,qcm2290-camss-ope";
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
+			interrupts = <GIC_SPI 209 IRQ_TYPE_EDGE_RISING>;
+
+			interconnects = <&bimc MASTER_APPSS_PROC RPM_ACTIVE_TAG
+					 &config_noc SLAVE_CAMERA_CFG RPM_ACTIVE_TAG>,
+					<&mmnrt_virt MASTER_CAMNOC_SF RPM_ALWAYS_TAG
+					 &bimc SLAVE_EBI1 RPM_ALWAYS_TAG>;
+			interconnect-names = "config",
+					     "data";
+
+			iommus = <&apps_smmu 0x820 0x0>,
+				 <&apps_smmu 0x840 0x0>;
+
+			operating-points-v2 = <&ope_opp_table>;
+			power-domains = <&gcc GCC_CAMSS_TOP_GDSC>,
+					<&rpmpd QCM2290_VDDCX>;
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
 		mdss: display-subsystem@5e00000 {
 			compatible = "qcom,qcm2290-mdss";
 			reg = <0x0 0x05e00000 0x0 0x1000>;

-- 
2.53.0

