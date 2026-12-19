Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655138;
	b=1PbMzl39Tb5Hp+OCS8aYe2G8QIfZdny4/jW3BbryDUxISL/u/vlgjhiidgFHQvOh2+on
	 ehSnt0srzjBjvtHkEMFhCIrLW5TXlQYezTZy7XW6ktV7mJ0IA3LrcgqGZ/J8QS0J8Wlu/
	 6pmlzP/1FS4N1icBDZyYFzNKfuoIhIxWktrMJ7ybNIm25WcK9fmjq0wEuk/YTW/+TXXRI
	 U9jNIoJICe7RHA1PO0+6N9TngmemRS/v8nL+Kc1wWnUlx6N/p8wfun3T4Su6y+m8JfHcU
	 gJt3BnqOcFQjhoEkk4gM7MCH1VicroU/pkF8mQAFGT3GDWv2/dvmI6uWO1DKHSaANcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=;
	b=SzaFnx9je5u7HQEBgD+ifFS86wXhVyOcRfv9+ymsKjVX3ZZ6IXwkrUK85IFRGJBJtI1R
	 RoI4MwE+sJneTXUwITYjRVzSTnYrQXkYriGASo9b+kTcNuOa30eJYP5KLDHhxm23bfe3P
	 RnZxUO58kvaKhNtzAJITPACXVkDlncQ2sNLQthIuxaBTDx8eJwXXmvfA88By8RGouiq7Y
	 fEhcbBa8pDONgGDNXu7lHbw9gdad7UxtJMJ1myc6PE724dIoKqb5Q7ANtXfXul19g67T/
	 XrpYULvZUdH0x6LaQQ48xL7pqWnwkYX1TF1YzJJr0+xfYvZZZNm0U/NVjgZDPSpxuXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuOaPFX0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZo4XgRS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86173606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86173606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kuOaPFX0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZo4XgRS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3PjYO1377361
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=; b=kuOaPFX0ednHNeP/
	iJInM4Aisb0WcgUZtmrONaF5jV5rF/STFN5q7cMPxJa878nRK3UuSl4CGwY8raYN
	7KQPuMnpJzLWwhq0JXTze01sNQVMFyTuWcCBNkbzcqc0nWaxVVt1NP/fLk1xl174
	cPnAV9bnwa3O4g2gLd/FVNyoRRrHrWxg9MvYDfZ09kGEZXhgt6XHz0PwrtbnlBxt
	GJJnERL8qS6P9EHJyL41ZlCoG6vVlK6RUKDlrLd5ps52hfCUv/mRrqHDnXeWABt+
	voS0QOArr9BTtX/qvq9sS0hCMBH/wUgi3l/8b/TO4yiIpDbS/niDECl+S6P0FeQ1
	e04+dA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0ug47k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:56 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386a0f79047so2980219eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655136; x=1798259936; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=;
        b=hZo4XgRSICe1+FJ/MJTJ+XkKMAgsnQJu1PKQIz/sjRn82hVHYeamz/3G/M6bU99hpr
         H2EPgTjBCfHDXr7WgiPxnSkOm/B0vTnptDw3uY4Fi/Dp1qIZechogkXmWX6zzNazRTa2
         EnoNSX81KonJbiKsxN0DVB94q0xlHDcAjRXVi372lqLlV8s4QGVcHcJtw7D4MR6OAueB
         W4PuJlOeSrv3ZyG8wPH/Wlkly3eLWdySBN5zVx4v1SXBprW1owqUKjuTEsDYF+RkM0/Z
         Mp1J2IzWLmnYvZqVIGIQNVhQJH8iw5jWRJjZ4hIand/mx0qGhMy+EbL3rsP+wa1hNTNi
         SKPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655136; x=1798259936;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwxwFqiE87B/f/qmXCwIx2TmUGLQp4bnA1Tc0V6/FUY=;
        b=T6b004iLiyHpXbT9FFUPPJpG9n/bq/9Qm2hllSlFyEbtKLiOwqbXghTs6ExCiXIfzb
         FJkvFp2a7f0he9WP21KGIQYm03mzkaZ8/m5Tz44TS6NfgwmLOcYT2kOPW53u9vFFINHk
         j8Rp8DQZnkVRGViPhgKVNnXAS3tmEV29yHKCeMsyGCwX4XhM+6VOQAnY3zcvQKpcOcpS
         /dSRz2xo2xQjWR6Js4kH1w+F8rjX7HX2Jrz0xNBauG4dIhkwdIf9/K3igRnSp54fJzyG
         5QghLDUK5SPfd9vKaBEisUhHVXdvTd6GLXsfAAyEylePXUOJz6k1T3fLpyuO7o0feBfX
         5vow==
X-Forwarded-Encrypted: i=1; AL+hErGqlAxobdozLeTlUWF8WuHL7KKykk0s7wm+vy/Rd7aa37qSl24BEqw/5l/B0wIeHh9MzwHTva8LsBHw@vger.kernel.org
X-Gm-Message-State: AB4q+uGD9F1QrG0zbzbu1+gyyDEOmE3/BmjxUFmf8wdsz/lAWATnISAE
	mJ0WNiuXN0bRZBVAjM0BW8XyiAVO/7tyNT4MWAUhVKwb7NdDYP+fG7NFC928sKPsWgkIS4BC9tn
	LQDt1zaTw+SNBLRzb+OWVpCEKJww2/wLF8p+KD3UqrPMjRF34z2cyc8ahQv/hLHoi
X-Gm-Gg: AZFdTZdWgzqKcB92AzToqqm1xAnTX4d8ZELTp6dsE2s42svU0Af4EgPEZPa7aT2x1V+
	xyGaRrZQlxi69sqh+mK4+b9NV3qAWmOqZ/bibxyYEiah7UrScZqAv0OHtIAw5AK6LHguWpDRFDU
	mc0dTYEihaBpMtiHrDgVDjA8wcnWnQyVVI9mQWgZIm0jN9RCo7ghA/nye4aZRjTQRt3+vPEjMBY
	6i/kWqDyP05rDdEbVD+AAOfMTkr8t+WbkGx5/5+KN9BxHNsDUh7a5VfMCCWrJGIBUi0SllaN26M
	uLX6ybiGe7G85D7Ghie9jK/iD6l8Qm2dLRrZgxWMA8CPsZB1xQiEKFYr4IChUoRHSlJdlVvIlX8
	oTL/6x/79/FAdWllPMayCdyy95GR/vElrmlp+vxvNB+MdxJxNnNYQhoiSHRBbItmx7kphqu9i4m
	9GWkUavsg/pHsOmuLkvahlPobV2RNjs4fKmFJ6I9aoxcLc74FFRb2eScrmJJGpcZBv7cT0ZpKfW
	D5d+LtV1qPjIj2S
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr935948eec.16.1797655135564;
        Fri, 18 Dec 2026 20:38:55 -0800 (PST)
X-Received: by 2002:a05:7300:214b:b0:38a:7bcb:a896 with SMTP id 5a478bee46e88-38a9a382ecfmr935925eec.16.1797655135007;
        Fri, 18 Dec 2026 20:38:55 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:54 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 10:08:16 +0530
Subject: [PATCH v10 06/12] arm64: dts: qcom: ipq5210: Add C3 CPU idle state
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
Message-Id: <20261219-08-dts-v10-6-bb55f6058f9b@oss.qualcomm.com>
References: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
In-Reply-To: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX8ftqeL5V5v7m
 YRyZUcwkrgwfCEv1u9IaxElANNmQy0khI2sq3ouXE8Eym8WA7VEvIl5lwrtlnHdfmcz27KjiS7p
 JYGiKuCyrqFalmN/x5BHR3oqOacnWdgzjjzisfhnaDi6HaOINC+a8nAUB1AZetu1x9wcnLKRHiO
 uH/8FMKuCWRCYp7ED31GHUPQAIp6lqSPAyx66ZjzqBqhMkc+Ws1d9tfwB1FRyT16+Dvk1XhgyUR
 A/oJNi5MFXNvBMWjP05VX+99cXJcU3W/KobnnMENkZ8hf0WsCs+fCgGjJmDqox2/Y7G6jTXxJNY
 8nueEOsVgdNNq/jncLN1aZHXNnevmkLoPFmSEXQPWiydQd+cNr71p6rbQXO4fM0jZ8DcoZ+8h2h
 H+nnkDk2wHGPh//2mWcSCTkXM+pwd147fOldQFUQf3xU75X4XG+Sb6jOoMR4B7Z2e+0/XnE/sig
 TpWUvDQMjaYx/BqVyeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX+O+moJejBCDs
 sKWJSXlQL9joud2QerI0elaZ7sbICn1IaNET3f3iB+9nK+7pY6qovJHvtXhrX1ejBUcOAcOzVep
 drt8QR2TBjuVj+cAxtc8cGxk6LVe+hQ=
X-Proofpoint-ORIG-GUID: v77VdeTS234cpY71T3aqFrZwn-fvLZuq
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b260a60 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=htJOEU_H5k7FWxx7BZ4A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: v77VdeTS234cpY71T3aqFrZwn-fvLZuq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190018

Add the PSCI-backed C3 idle state for the Cortex-A53 CPUs and wire it to
all CPU nodes.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5210.dtsi | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
index 4b4546872021..133a683144fd 100644
--- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
@@ -49,6 +49,7 @@ cpu0: cpu@0 {
 			compatible = "arm,cortex-a53";
 			reg = <0x0>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -60,6 +61,7 @@ cpu1: cpu@1 {
 			compatible = "arm,cortex-a53";
 			reg = <0x1>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -71,6 +73,7 @@ cpu2: cpu@2 {
 			compatible = "arm,cortex-a53";
 			reg = <0x2>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -82,6 +85,7 @@ cpu3: cpu@3 {
 			compatible = "arm,cortex-a53";
 			reg = <0x3>;
 			enable-method = "psci";
+			cpu-idle-states = <&cpu_sleep_0>;
 			next-level-cache = <&l2_0>;
 			#cooling-cells = <2>;
 			clocks = <&apcs_glb APCS_ALIAS0_CORE_CLK>;
@@ -93,6 +97,20 @@ l2_0: l2-cache {
 			cache-level = <2>;
 			cache-unified;
 		};
+
+		idle-states {
+			entry-method = "psci";
+
+			cpu_sleep_0: cpu-sleep-0 {
+				compatible = "arm,idle-state";
+				idle-state-name = "power-down";
+				arm,psci-suspend-param = <0x40000003>;
+				entry-latency-us = <181>;
+				exit-latency-us = <149>;
+				min-residency-us = <703>;
+				local-timer-stop;
+			};
+		};
 	};
 
 	firmware {

-- 
2.34.1

