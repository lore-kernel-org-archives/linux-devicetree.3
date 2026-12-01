Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095716;
	b=aMpFGNTXIJQ8ApKRG55wvEr1GQCQeG0F3XOBK8e5EkIrqZeTvCja8JuHgoOV9xU8Rkvg
	 xk3IufyddKUGZVv4Art4kuuAugRLmdjhp7PjIUkLVsls/tjzGy0jRQcDaUglaBHrt4eoX
	 ERWKegf5UKNU32D1lFrDGSLJXocGme78HKvwdm4J6zXdYatqJPxBZptiEizGTjpQoCTET
	 jPgv03pcFuaNoujPg+4cHv/pPGEA7X+6AyzbU+P3/EG4ZbfJ1AKBr6gKYXxW+KVMcX2Bl
	 2WbNKs2cKf355uHbpcgnYh61u0BqkMTdkEF3HA62hPlg2vM3u8yofDG8UBxUmQ2ANcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PUt/fN+ENfZ65PWLdzATuoeiUrUM7uSTzEZTU/4ypKc=;
	b=VW78aVLh5UyO/aAeZiZRZEjcMyh3tF0qtCobOWdqhy49FuVPzglosI5mC5QcLJnV1Htv
	 7Ihzh8hlosYmWZSZMxK/PVwZNoeLbNyyJKeQVtPSpVmosO0iqNNlDXnvK0npbOFQPjBfg
	 yvUJhktCoIQzh0TraZxXegJeULF2nAAYMbPPYdzpqMFlO27aB2nA3De2PbAMnSFcdlWZr
	 76S+i+mO6sCMSIfjVi2nvrAM6g5yWCGueLdeC19OljomOH8sLpYDh6s1I5wF1G2EBXxq/
	 T4wyG4he++lI6z5igul4fvAkQL6j64y73BAiK+QbG6KWHDNi2wQutjfUIStrkTfSC6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gtAvytag;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P+wm8COD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA377606A330
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 03:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA377606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gtAvytag;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P+wm8COD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B12L4vZ024504
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 03:28:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PUt/fN+ENfZ65PWLdzATuoeiUrUM7uSTzEZTU/4ypKc=; b=gtAvytagbzQ+j60A
	AolnscsOUigRxW6QygCjIaaOwtAt0zlarTtV0cxO56NM0apXzfyW/UL/HJLr6n/L
	t4M0Vuzcel0o2Dc3u72Bg7u7n7+AFDIN90L8ir4dIASAYQGjDMHsRd9SC78ojnNH
	ZfQFb3nF2qhTWriOnm0uAErWBfs6Z5ufr3eNqqLHmGN3+fljGzy3C4nqZFVtqTF9
	lE3x9KkDKJJB2P10m6dtNXSPJvoQKqTnf1gMZhk4628IT7H59By+s/uesqNdyQn5
	FYIBK+PEVTIUq4SE3DsXtaeTBaI9rnQF+eNSZos+PFGAjVi9D4VrHaP98pr4hZ+n
	ajKesA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ffgsec9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 03:28:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93cb7f9bb86so2119757085a.2
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 19:28:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796095714; x=1796700514; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PUt/fN+ENfZ65PWLdzATuoeiUrUM7uSTzEZTU/4ypKc=;
        b=P+wm8CODHKwYTtsCpJbatIlpf1KPmpGA/m8DjMBy0MIEJQn844sUZ5BVo5+ke4FGSz
         s/ufX5FQk6Wsd6rd9/6fyVxHgLwriJKGe36HbcqaPyPYp9pvuBc/3fH0BnIm4lb09KXe
         o0sNUjO5In38lMcWc2EtGly4Gpyp9Wy/zjtumCTRuxhjnrogC5mhatuxZkOOXSmRBy7V
         pRv9YWq+vjA58lYfI/sinXX2NsmKPl3OwJUjdi7J+xoWFSXtCpnc2i25Eamp2rwXYWgv
         1b5ddC1/lWI+Pew4Dmj0fLEO49Rw/MMKzGq4Hq90Yne87gWuv+JWDEdbYPqrmrdBWoNH
         EJWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796095714; x=1796700514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PUt/fN+ENfZ65PWLdzATuoeiUrUM7uSTzEZTU/4ypKc=;
        b=x2Np3z6gOrmYsMQnzm4NcyzoAxuOTT7SntcXdUss3Cf8H4IzjCCUCC3+QJGAMfgsue
         A6iUELpW7kabypxv/wJcwx2XrIN5T1TUb1xusMu+VQc0E/JRO6yNCOEJd6qKN4Esr/OM
         45fUswHuFVJKCLma/I8KUsbjFH+fRPsWUUYTVtszAKod6SwcBqjhzaO+MEy22WadMPSb
         qBsb5UUHLGneCfoguWVC/lKFnTtxHl7X7GifkQVxxCcngfQeRHX/j/HDgsrXNXXsOpOd
         1gxtHN8aW2q+g09XOlLdssZA1bQ/+oVHe9ifKZPpII+fEtY1/ygqj9j46W9DWgdfhsQB
         k2Ow==
X-Forwarded-Encrypted: i=1; AL+hErEorYFWZ2XEV8p5gscFi2jr6HQ3EnEKGA6ipBNvkC5n8K6DRDy9oXFsitCXngDmWUzJrZ8T/UKVWQNk@vger.kernel.org
X-Gm-Message-State: APuU4Z+q2ufTC9QIficKksho982bgJdvIn3tVBJtKLCKGZSCn3qwTzQG
	npGVLyPkvRcvfiD4Edvbaf6YK/wHROo0ZsR34jiLC2q45ZJAuNG4QJ+1NTpdrCkcQzcryvD+wGq
	eI6TUhtKg2MvuELRhkID35RTG1yXQGwsCRiezX6kEq1KBjwwE90DU3RU/6/uCvEy6
X-Gm-Gg: AZFdTZfcx9tA3O3vS2mcw7wQcNN4skd5ZRnT68cwAZ58BaARuIcmGFAtVZ59Xb4jGOQ
	cxP5JAYaK/k4LHDKdTRDk5OMOwlh1gzFXCr0cwDpKoiRlDooxOgYkucWpCeeDlrQv+7kv2SOlUR
	aO4hYgxP2ErZRXsnUYb1kLwJVwq8doiGsPko4UkCv2V3HBQRex9A0pe7ydlRgfLJoNmdbDazCjz
	Svj/YHuPMN3ERBhzXn16RKrLA9JmYC8Qp5xaDyWtpQvAUoIKHyL+o7MMjvNpXXF9p117Y/6DI7e
	FpnrgUpttq85sDxFTk0kdEtlXTs3f0hWe+a7lfSaaolXV99opIhtZKvE8NrhX5PW7xqhlZ6hrbv
	/gGA5HTk3yUU6H4iOEL48Cnt5QvoZidvLtHqeV00bevfQeYThxK7f8SqgKmmdV5U4ilS6reymaA
	G9X5ATScuAqUVLgqdUhcuPVCGogIrf82SrLjW9N1k8
X-Received: by 2002:a05:620a:7001:b0:93e:c12c:f136 with SMTP id af79cd13be357-949bab3ccf9mr5558944085a.81.1796095714042;
        Mon, 30 Nov 2026 19:28:34 -0800 (PST)
X-Received: by 2002:a05:620a:7001:b0:93e:c12c:f136 with SMTP id af79cd13be357-949bab3ccf9mr5558941085a.81.1796095713481;
        Mon, 30 Nov 2026 19:28:33 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb418241sm2679643285a.38.2026.11.30.19.27.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:28:33 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 11:26:07 +0800
Subject: [PATCH v3 1/3] arm64: dts: qcom: hamoa-iot-som: Add pm8010 camera
 PMIC regulators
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
Message-Id: <20261201-hamoa_evk-v3-1-d3dba76b3267@oss.qualcomm.com>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
In-Reply-To: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>,
        Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796095663; l=2861;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=qCsz+ux/6o2mtzBrJ7q94Tq0c07nKeoK7YCFN85QqPM=;
 b=1ZeTH00i8eBGCmmEsMogGtTdSHOLtZ4ab6s/lHf11a8ierIguMlGSPbn8bekHePTecHW44ZNL
 I0L0nT2SDzRA9pE9GtW/iUyNjv71iPbmKW7h+gH7vJqb3PrQdTE1dVk
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfXytsjG/ddriME
 mrvcJuSB+/yTiux0vM2MZV9TiGMEvPrwBQO+oW1Vm/BPyy6Uf2IOS5fTg9zLc3ufHpf+Ya5I+C6
 nTI3IFi7BluWAlGqnA16ZOydtbIdXCD0OqeJYwpTChXKilMDM+P6JcDTHA0OJvCZRsyaf3jPCdS
 KSzrusJlcqk23aK7jcUYvEcWZvp5X9L36vwgbjNVFgD73WZPj7d43vs3fCYZJToaPceTtodwZHm
 OysuSgwswBTA3p3oxV6pg5T0DuXPBqxCj8KUd3vTl+evP5Xl8Qs15BN3ZYcrJpAbBM2H5XKyuhu
 lfNf4jETHF6JMwu4ZdhuV5zwSTVKitjdyvmpZLjMXSJObjCBSDJYCdHvM9zggL3SNZh8X3qB1et
 o7JC8u/IHQU6YrXoWGZ5lrBV1NcPaX2lzR76sOuLIXQ6ysHeXDC84oVKWGnDTd2FJPXEMWhKeDN
 tFs6sokYToPflpotULQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAxMyBTYWx0ZWRfXzqX851BoTHx5
 +MhS8Ru8fGbssE8BVSNhBsK2tjusr/EziXvAjojBevr4m9Az6z/AesqJAefvmU9QsLQZivEZC4b
 JQYES7+0/9o30Go/GQr7ANfNjnLclKM=
X-Proofpoint-GUID: ljmneBW832xrlmzy57y3UA8x9SYafI26
X-Authority-Analysis: v=2.4 cv=dvpOmFg4 c=1 sm=1 tr=0 ts=6b0e3ee2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=0QavHmtauwf8lE8xQ9IA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: ljmneBW832xrlmzy57y3UA8x9SYafI26
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 adultscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010013

From: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>

Add the PM8010 PMIC providing the following voltage rails:

- vreg_l1m_1p1 @ 1v1 camera core (DVDD)
- vreg_l2m_1p15 @ 1v15 camera core (DVDD)
- vreg_l3m_1p8 @ 1v8 camera analog/IO (AVDD2, DOVDD)
- vreg_l4m_1p8 @ 1v8 camera IO (DOVDD)
- vreg_l5m_3p0 @ 3v0 camera VCM
- vreg_l6m_1p8 @ 1v8 camera analog (AVDD2)
- vreg_l7m_2p9 @ 2v9 camera analog (AVDD)

Signed-off-by: Tingguo Cheng <tingguo.cheng@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi | 61 +++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi b/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
index f139f3adb93353ebf99e65d8bdda4e9209e2ef00..8b557455defa745bf5dab94bf5086001ec4bfab0 100644
--- a/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/hamoa-iot-som.dtsi
@@ -376,6 +376,67 @@ vreg_l3j_0p8: ldo3 {
 			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
 		};
 	};
+
+	/* PM8010_M */
+	regulators-8 {
+		compatible = "qcom,pm8010-rpmh-regulators";
+		qcom,pmic-id = "m";
+
+		vdd-l1-l2-supply = <&vreg_s5j_1p2>;
+		vdd-l3-l4-supply = <&vreg_s4c_1p8>;
+		vdd-l5-supply = <&vreg_bob1>;
+		vdd-l6-supply = <&vreg_s4c_1p8>;
+		vdd-l7-supply = <&vreg_bob1>;
+
+		vreg_l1m_1p1: ldo1 {
+			regulator-name = "vreg_l1m_1p1";
+			regulator-min-microvolt = <1056000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l2m_1p15: ldo2 {
+			regulator-name = "vreg_l2m_1p15";
+			regulator-min-microvolt = <1152000>;
+			regulator-max-microvolt = <1200000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l3m_1p8: ldo3 {
+			regulator-name = "vreg_l3m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l4m_1p8: ldo4 {
+			regulator-name = "vreg_l4m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l5m_3p0: ldo5 {
+			regulator-name = "vreg_l5m_3p0";
+			regulator-min-microvolt = <2960000>;
+			regulator-max-microvolt = <2960000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l6m_1p8: ldo6 {
+			regulator-name = "vreg_l6m_1p8";
+			regulator-min-microvolt = <1800000>;
+			regulator-max-microvolt = <1808000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+
+		vreg_l7m_2p9: ldo7 {
+			regulator-name = "vreg_l7m_2p9";
+			regulator-min-microvolt = <2912000>;
+			regulator-max-microvolt = <2912000>;
+			regulator-initial-mode = <RPMH_REGULATOR_MODE_HPM>;
+		};
+	};
 };
 
 &iris {

-- 
2.34.1

