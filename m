Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245194;
	b=VIkjyV8hZi9fjC3umQld6G3WXP9zpMQ7BotuicCwFNQAdZMOiKuU5yZpeIBlmI9kORJf
	 xVn5ldPRzRMUpeIheLR8GZfcYEG5hpgnPYj43MG6yQmvKKrE1/VSPsxwGazKGV1zUgkrB
	 HlIU2RDTMET3lvM46S3o7dVLndhdlS7YFcnVjzlDdShuv7adV3sYwlMXCq6dL0BUjG8ab
	 rbRe/saKMBJP3fzJYwf9b4CPwyf6o1080/g+Cuk01GQJcZuN3eCrtpSNYH+DyPY5kqRTN
	 pV+OJp9a6KwQKKGesaBISqBxbL3KVK7w4BL4aSaq/FzdfYUoF+sMd1+VRQzWjsKAJ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245194;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tBpilLduGmKWuZIcWoFGh3oRU6G+tnaV5vhyAjtxcwA=;
	b=QWyW9h3qaEdl9i5Z1psnj1SDEzWlXRLiSeLqHRnITDnr34zfNULwgQ0IhYy/sGZ/R/RA
	 QFeMu3oWIjMbbcGiePsyuCX5nOJ4vRJ+XBfgPgZfqUGcOeC47/uYoUGUrzxI7uPeO/sja
	 VDSuvqPryP3x56yj9qJ0x5gr9NOsfUy9XpT14I+5rxojfGvq+dnAVyArnMZBF6icjppsT
	 S1zuKHiZfkcN8rixPXnOvFLZtYRbDNF98HcB/xbLOZvnck3kIVcxlrX358qMCqKPb71VS
	 LefUUUUU/n48UbMLy3Y3HyrrpD0i6Ipdihx0aUGEk7nZf5t4OytTgW83L39si+BeOUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDTvjMIY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bYDbVNwR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA1160A3831
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAA1160A3831
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDTvjMIY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bYDbVNwR
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAhD6a2707165
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tBpilLduGmKWuZIcWoFGh3oRU6G+tnaV5vhyAjtxcwA=; b=PDTvjMIYwli83eWD
	kr1bWQ7BEo1lhcYyY1GOhHv219cjjLfAW5KgSVi0Ti7TrPCBf10+SqgrUlR8OgVF
	YsZkmBlCsIenkLC97CyRe+Qmo1NVoVOEWOWs1WRyZ5YmHG6exrMcN9911wvNtEZF
	bIsypBgBX7ek1sSun7rpLQPOCNHPm6nsC379OniTNahy3zAjdLTtSa1gO5zcfats
	2K6N/QnvZAMuhEQpH8ZI1kT0M8XeG7SRzy1Flug2phZFjacDC/FSNOTA+WT3WdaP
	BoXaOOaGJMjjfBZoPbTq9/mYDL0oOVjTLoK7crMRwJ0cMnEuLVOjapaO2gSRKwlc
	U73vGA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jja1gs59j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:46:22 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1a8a7930cso926521a12.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245182; x=1797849982; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tBpilLduGmKWuZIcWoFGh3oRU6G+tnaV5vhyAjtxcwA=;
        b=bYDbVNwRGHBxsiuAsq8YOwWcl2PPmtZTpOcoWuTd3TsB99REzOjwnuqZmZIjhM7RZQ
         8YFE28xRkbeJnrwGAvJ3elbH2PM1rQWkmRbRA6EAEz4ndXfoF32QAbRXAtDNugaDxhJt
         y7NDeL0mBmuazNalRzbtDaOZVnKsRcOSCuC7qS18FOKL7weRCyqZd+dOAkNJiuDsrJ7p
         yzB+cIbn+D3bywDIXPJ7PDITkmEPSdoD3IYeIkhx8/bII2ntn+9YfkLkyytbdeAIyy8E
         pHECxzbSsGnPbv32YlydcqpIBuTFsRCu0CQ9WMqCgrid86wNUh4DWzRHAqWECou1eDTe
         A4Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245182; x=1797849982;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tBpilLduGmKWuZIcWoFGh3oRU6G+tnaV5vhyAjtxcwA=;
        b=Uw89DvTfFYr0/AxVXZdtAQqBq73UEeDAX289bcAeBxStX5ApnoWNP0MEUDBQ1YObm/
         kLxsPF/NomemjYTsJ/xJhd1E16NWa8rGIH+hfTo02B3IetRXp30dhJuNT3dAJ9lJ83Zn
         TkVF3xn+luQOjYOALsKvb8lizojWBQxkV9NCFtTERiMeRjXzxVNMR+s0LtZ2O3hgws4B
         D2sCPPa4afhJXt9LxFcIZI4tRpDCE6MLdPEgGHtI+lQwtwVmC0SxdCo+t32IUKwyGGOb
         9eE2+1mrxxPd2P3RS5FYQRBbDNke3Q6Ker2dqYxUdqXWevVwjtIiQSQ8pUWt/trwNifC
         VzTw==
X-Forwarded-Encrypted: i=1; AL+hErEMtniv4beeMfcAalR2qBX3DVzD22Z6fZINeE+0zNLk6MV+6MhnEeluwYdJW9MiiIwb5zoF17pfTXEh@vger.kernel.org
X-Gm-Message-State: APuU4Z/QwhjcVskOmL1v52Kp88Lx2n8ZtbrYGJ9bdvVXb6HeF/DDzfJQ
	MGvS8VpyunpH34udkmANXoybSubq6G4VDsyg+4EdpQz8/5F6WvHJdM5hiOPybBKZ0SO4+FEMl6w
	H9c0Ve8l4tvm19hleyKaQYvjEToRxJOt/FKUuuPUTnek5C0f/BcG1hyc5qniVSI1A
X-Gm-Gg: AZFdTZc7bnXRgJFPM06QIj4BiwDLq+9Xz+3xeNZBemYEW4tTb/QaCF50sz1UahZAUCe
	Q198shnT0B2ct8DzW5lRu7kRtV9Ve45h1KMBZmoiR69ijYPoR7QJvKsuGUHeG9qgYN2Gb1pE1cf
	yxodgUssGWuA/0Ltz6DW6AmmfDTXBwzqS9BLWIKgMP7aLY8q6G0thH7EKGjzt7xBCUnraqzeUT3
	tsJf/fgWMGwCK1ImifBbyc7GHYPkEz+14CKtkAgn9bmQEbZcSC4U0Enz+nE9vzM1GM7grzhPBqK
	wSc6KqqcxyiGbdsDG/YLWjM3WE9bdEiKEbNMpX83OKGwuV2UN20ECHMcGUuZo1gugR6KRBJkVEm
	7YCviREs9je3VWyxRncd8ewnYmt1YV2oWbg51OuAf0/tDt5+JUzOR/n0eAQooQKParScorT2Lxp
	dYrHTjnTSClYTipUKzny5SmmkHlRT9gC2C1WUVALgZZ5Z2hBWjUQ==
X-Received: by 2002:a05:6a20:c895:b0:424:21f6:9730 with SMTP id adf61e73a8af0-42421f69f1dmr3546876637.2.1797245181675;
        Mon, 14 Dec 2026 02:46:21 -0800 (PST)
X-Received: by 2002:a05:6a20:c895:b0:424:21f6:9730 with SMTP id adf61e73a8af0-42421f69f1dmr3546853637.2.1797245181207;
        Mon, 14 Dec 2026 02:46:21 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:20 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:32 +0800
Subject: [PATCH v25 6/8] dt-bindings: arm: add an interrupt property for
 Coresight CTCU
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-6-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245141; l=1754;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=icbknvjFK2vf4oKtSEHbsU4cH2Y3pwIOC3H2EHr7Svw=;
 b=+ZSbj0/U4Mbhk1Te5XHD9uIy7hW+hkU0hTLBys4QuSFe053kF/68j+L1KV4SqMXEGgTjg19J+
 xXjWm3wzoqrCF9iWSZtHFtFLBD0LV56ZTLj4q7qTdkronrp1/mQMG5v
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX0fqCwQMR1zJv
 hdsmJoaIdK+WO8guxDknqA1jb8SIjnFOygnAgkigGwffRoywTf5VI8+HMwstikSKeLhhdHbfQUk
 XNz7bvKAeiwM6x5r2FozfO3icJZglTU/JEidZtJT8S5MAzBPRWPYUjXLtyyJmkxlLqXsbZjPhq7
 L3iT1tiTfHHqiuEjByaMwYmumVUMOvZIRQNIVsdiQ/asHy4fPvSCD5rmB3gSIQXySQUmA1Fzch7
 NDzAGcqJUcoT4hc8UTYNhLfRxHdk4flKL2pflkC1K2NMuoC6PBsrfhHAp562WH1DTw3VHWEv4d/
 TBi/4ITEWO0AVOUlo9Adodvnj/HAnYuX6Y0HB5f/RYMhoDKD12zB1nzjfCjFNrXsFhWojSDGClg
 OOyUY1Aqt/FNhBo31uO8A1fRGbEFsjz29q8DF+ACTndcN/ArLI3Mh3vy3qborZf42zQ/DojerIp
 WCVPN2LHBDVNrmG+Vww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX0ET5na1pUIjs
 YF/Bv6Q/msJSUadR/0ZQJwgR02mVMER6UC3QR6qHKFdyABJb/5pfYZG/xSCjg1YBVBlJX9zL4PC
 /M2+4IHxG/0Z7xFX3Nr+j7sPqSFILvI=
X-Proofpoint-ORIG-GUID: N49K0yVJEySBu6OxYp_Op7wLfRHFo5x7
X-Authority-Analysis: v=2.4 cv=Z4h5j3RA c=1 sm=1 tr=0 ts=6b1fc8fe cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=gSyxy6DGYGa4b6s9XCEA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: N49K0yVJEySBu6OxYp_Op7wLfRHFo5x7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

Add an interrupt property to CTCU device. The interrupt will be triggered
when the data size in the ETR buffer exceeds the threshold of the
BYTECNTRVAL register. Programming a threshold in the BYTECNTRVAL register
of CTCU device will enable the interrupt.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..decb404e2ab1 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -49,6 +49,11 @@ properties:
     items:
       - const: apb
 
+  interrupts:
+    items:
+      - description: Interrupt for the ETR device connected to in-port0.
+      - description: Interrupt for the ETR device connected to in-port1.
+
   label:
     description:
       Description of a coresight device.
@@ -70,6 +75,8 @@ additionalProperties: false
 
 examples:
   - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
     ctcu@1001000 {
         compatible = "qcom,sa8775p-ctcu";
         reg = <0x1001000 0x1000>;
@@ -77,6 +84,9 @@ examples:
         clocks = <&aoss_qmp>;
         clock-names = "apb";
 
+        interrupts = <GIC_SPI 270 IRQ_TYPE_EDGE_RISING>,
+                     <GIC_SPI 262 IRQ_TYPE_EDGE_RISING>;
+
         in-ports {
             #address-cells = <1>;
             #size-cells = <0>;

-- 
2.34.1

