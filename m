Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116695;
	b=SpB5bqWQmG7hHlLjMgR9g06xC+l3TjVYzIUe1dk6VkLeAXbbOeR5OOD2NoB9fdT7MbbY
	 dJuoPw/MGIPFUOyNV/2rw6693HsVEkH/m+0otZsAajA7d0YTv6e//AkB1mRFhXCKxWdkz
	 HwNJYRmWgnm5LP07ZdQNi+NvypN2X6uNG8hKOJPsT0LoKJalGQn3qcHGX37Ub1ewP3OG2
	 MO31XHgCGXjZmGrBv7tpb1BmXTLshg85xCZwhIIeIGJrBQjUQzKkzI5gOcScn/SNpvmZd
	 uqzM3E6/Cq4DtTJyI0De/RH1Wz3GIs20CUhweyAp6o82oBUBcnWDlU4JdJRw8i5WZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116695;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/VbKcrguxh6v2SMiIO8bry4peFw7ig+f7vthneAMkjQ=;
	b=sxlCkh2HmGGkhEZBiPqJnLOCqwRin2cczoS9B7akE6FSJFL59fLcDnU1xg5/Enx7TT8y
	 4bqR+C9CZMKUr97AAXzVWICKT9iBXwFJ1hmIJ1rUFhsKKiWRtwJI6hcNaB2PR9bwtX4oq
	 HC7DY7BtpqiQi9wJJ/YLR+BkLFpdSaoeQk5rNkaPeulFhOJ5t1C3pJVNzTBv+D69GEoP8
	 fZrgf7W8gMsE8aRpU01T1ZsAYTegShh4iz4YblGX31y3et/1wCwcugYmin/iFDM//sgqZ
	 FQuWZGQrnS81QW7JePphXrcr7l++s/6Zx18yLLCNGUNDDfx8zxTaZtLoxP8Lt+04enQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=majuXeEz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5iykRv1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40989606A330
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:18:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40989606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=majuXeEz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S5iykRv1
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16ml3n469224
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 09:18:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=/VbKcrguxh6
	v2SMiIO8bry4peFw7ig+f7vthneAMkjQ=; b=majuXeEzfiMANPOGeQOb98nOQcQ
	OBpThjRgcUtJDeLd5m1iy/6tMO69EVX5uQdxjEVyNpCBLzuuBmerB6daISJOEl90
	ab2IvKuo136cU/yapv3SLZ/D/GxONW3xLjjUOVJCp33bsgzQL6OYYPMM5VNJrKKI
	pU8IG6Z4nkF0iQm8HWqtegZtNMSubvVmQ6+KOROK9VnyIbvChUU3Lhahye8RX4Rf
	vXkPZOBgaN5ZrZX/8pDWttQDAMPrwYZaGkWaKYQGe6Lo0KZemvR9OxDb4geguGvs
	V+5hsy4FW0CPvKiUhOMrABJ1n/pqYZ3fhsa1u3KasQrtibCIxpQooPDnxrg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa20m0x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:18:13 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8a0688a43d3so8522476b3a.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:18:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796116692; x=1796721492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/VbKcrguxh6v2SMiIO8bry4peFw7ig+f7vthneAMkjQ=;
        b=S5iykRv1X8Rvu8z4OsCCtBiTugLATeLYcMNZ9+C3vKTexWC3Dq9mlGT9FlY5F+cqvn
         9olqpQVD7zNfd0q2YNz+U/85+wuokybtkIxiXwmhHssUQd+i5FXhGHtGVO4zwuc8DK1Y
         +L5wkIAsuXriv3OvCfEer+sF2omeMEtFE40RL4dEaxBXpBLNfOBgZVwjW2aApVTESEY0
         nJOS7k4xU0AotS+aWaqSkprnjORD3JZdxhF1d5v5lderEoKgKZVU4/rmUpWmbkwnbDXv
         Fk8MvvIbT+KgGi/VIRnVv3nx31PbdRLCwAKP1dEVJBd5oVXCxSTrs9+SyfNAVn8+yDjO
         ePdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116692; x=1796721492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/VbKcrguxh6v2SMiIO8bry4peFw7ig+f7vthneAMkjQ=;
        b=soQoeKUQJJS9Xb9SWG1zjLVbxIKYxaMd6xQcZL4RiMnf95db/8/EWLxf8ISmStW76y
         qUgxqBX2CiTDHMVRw32aeeNfjZ/rikx2E2k5rwJ51Z9epUj3d7kxjpL0KdXdcZDpQ3/X
         KgBogPHATLlk7Bf0xSdtCZTAKxrQgoj8cSjczSU6kTnpzuD4wO3uiaVyzLhQJGXaUCjh
         8/JVcPtOJYj0uP/+hhTTUsVwmutEYzQPQUdzrLXwibAu3pY81NYUYCZyC2wc8hHxQ3Dg
         AEGRWGkSUkLLWnehu+K4ys+0Al4/7jHQaePw5t7pdWY7A5/bovpi3MyzySuAV7Foo08R
         bJ+g==
X-Forwarded-Encrypted: i=1; AL+hErGoqniZpvuPNMBqzezs/f/5f5UeIUT3O2Zrb9QeVKTsKze9EBLMgy7gu/eh+VYkWIiJZyvN9zbwpKzV@vger.kernel.org
X-Gm-Message-State: APuU4Z/9XJeBrvAv06WmVkWsvyzaAW+BjFsdEyzc4PwCf7R9vanBp0ZX
	/Paf2SR584RcvVzOdU05Tx4UDQTOEjIXinT4Ig4MelM9Dp4tcZ27XNor8zmJBCwrMkIwzeWOs9N
	uAYQsvjO+/bvoFxw9pzL9CiJAKwqIaZFc4vG5loQF3e0qncjrDxIFuxUzC8j0b7sm
X-Gm-Gg: AZFdTZeTf8JTI7gvnqlsG5L4a2uO9iFP3wg+TtWYLBw/2XxFPHRtp+GTm7CluQKnMq/
	UHmicwSltcR0Uj6g/GIViieAkN/M1f3L31MvHvwurnuFLmmW3BCm/ZAsSx9dUbdtnjVR4vAthRL
	vDzLo5ou33jsY4whfTW2/y1hpZBNcPaKWLiNzs+VYbbgznvsG1wsToHRXgHfjwSaa14Lw3SOvke
	irdh4kGd1+lTkSQl3OwgkoEScvHxCeCDoZ7jtXy760PTcUMze8nO7Yfo7TkbUVA8ZyO4lVDc9gb
	YJZL0/NLlu8yh3ZoDAqigYxGfCiYivdM4RrJb8z0ryf4mFBqImHqZEvaM4eq2L2e2QPm6/DDpdl
	ZDRovmzbSfAKjiKSD+JXbwwxZqWpx/DODGCXDtkA8Pj8VwqRjBRY8CT8cUwqdEpoov2kZJL/In/
	/lohy0NUp8W95j5SBYPNI2Vogpuw5dtJWj
X-Received: by 2002:a05:6a00:44c5:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8c87ca520f8mr33592990b3a.33.1796116691723;
        Tue, 01 Dec 2026 01:18:11 -0800 (PST)
X-Received: by 2002:a05:6a00:44c5:b0:8b5:9654:d340 with SMTP id d2e1a72fcca58-8c87ca520f8mr33592951b3a.33.1796116690975;
        Tue, 01 Dec 2026 01:18:10 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm19583190b3a.17.2026.12.01.01.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:18:10 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC 1/3] arm64: dts: qcom: nord: Add remoteproc for ADSP1/2
Date: Tue,  1 Dec 2026 17:17:25 +0800
Message-ID: <20261201091727.415871-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
References: <20261201091727.415871-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e90d5 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=YBzuWTjwGWA_DxyxMcMA:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: uxmxRTelMfuOmzc-pk3YxJBvOiDIZD7H
X-Proofpoint-ORIG-GUID: uxmxRTelMfuOmzc-pk3YxJBvOiDIZD7H
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX9jDKfNefO7Ne
 qY6tt/fK2U8hh0YvQ3MKr5Q2Deo5cvtfBQvc4Nn7zDUIX9kKQ2Uis24kSGWm71wnxaVJe0CgDc4
 ul/KG/QprtJ2lr4AQbdKnmBuvz0PXww=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNiBTYWx0ZWRfX2eEa8QfA7jGf
 UsCY42qEMNYQJ6Bc5wFtR/gtFiZtSJdxk5EmtnfeAAtPaM9aV1R7B1PrTGcPN2kUIEMp1BpwRBQ
 f5DBucT0NbGIrTSdxbLy5tGUnhKeeMC6fG5hCVVVQ2mlc842CB4YCJEhtAhMsqCmHyas4EGG+7y
 m0CFLgHg/O8OEVQDPg1rLxHN7N2s+JLPc7r3rcKfUZAXNy7CCfystyTgmc8kt6cMCLIp3jChTFJ
 xjwPw56qgVqhqi/C1tx8Qp8aMg5t1y6JPOJQ8XgN0v20FjUDQfPZsqEce3mswXbxsa5vqfDw3je
 ToaqCfjSQj/hC2m6C8ILwRRxJnIp9OIu/Y3VVOBVuwErQEOhpxWtbfRVYw7IeESfxTqbOggKmeg
 Fol6i7DWwWiC2qWBszggSZ20LFl4ep+eC+s1g4L7p4S+UTs6lopBzG/P6a4MplsZ9Tou6iLCHQV
 WuV7C4CX50Ug+C4PVZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010036

Add device tree nodes to support ADSP1/2 which share HPASS clock/reset/NoC
resources with ADSP0 and must boot after it. The cluster relationship and
ADSP0's ownership of the shared resources are implied by the per-instance
compatibles, so no additional property is needed.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi |  22 ++
 arch/arm64/boot/dts/qcom/nord.dtsi          | 220 ++++++++++++++++++++
 2 files changed, 242 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
index e6d0bd21744e..5cde86ccd945 100644
--- a/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord-embedded.dtsi
@@ -1144,6 +1144,28 @@ &remoteproc_adsp {
 			     "mx";
 };
 
+&remoteproc_adsp1 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+	interconnects = <&hpass_ag_noc MASTER_HPASS_PROC_1 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	power-domains = <&rpmhpd RPMHPD_CX>,
+			<&rpmhpd RPMHPD_MX>;
+	power-domain-names = "cx",
+			     "mx";
+};
+
+&remoteproc_adsp2 {
+	clocks = <&rpmhcc RPMH_CXO_CLK>;
+	clock-names = "xo";
+	interconnects = <&hpass_ag_noc MASTER_HPASS_PROC_2 QCOM_ICC_TAG_ALWAYS
+			 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
+	power-domains = <&rpmhpd RPMHPD_CX>,
+			<&rpmhpd RPMHPD_MX>;
+	power-domain-names = "cx",
+			     "mx";
+};
+
 &remoteproc_cdsp0 {
 	clocks = <&rpmhcc RPMH_CXO_CLK>;
 	clock-names = "xo";
diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index 56778dd444e4..3bb719a2969a 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -942,6 +942,52 @@ smp2p_adsp_in: slave-kernel {
 		};
 	};
 
+	smp2p-adsp1 {
+		compatible = "qcom,smp2p";
+		interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
+					      IPCC_MPROC_SIGNAL_SMP2P
+					      IRQ_TYPE_EDGE_RISING>;
+		mboxes = <&ipcc0 IPCC_MPROC_ADSP1
+				 IPCC_MPROC_SIGNAL_SMP2P>;
+		qcom,smem = <617>, <616>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <66>;
+
+		smp2p_adsp1_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_adsp1_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+
+	smp2p-adsp2 {
+		compatible = "qcom,smp2p";
+		interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP2
+					      IPCC_MPROC_SIGNAL_SMP2P
+					      IRQ_TYPE_EDGE_RISING>;
+		mboxes = <&ipcc0 IPCC_MPROC_ADSP2
+				 IPCC_MPROC_SIGNAL_SMP2P>;
+		qcom,smem = <617>, <616>;
+		qcom,local-pid = <0>;
+		qcom,remote-pid = <130>;
+
+		smp2p_adsp2_out: master-kernel {
+			qcom,entry-name = "master-kernel";
+			#qcom,smem-state-cells = <1>;
+		};
+
+		smp2p_adsp2_in: slave-kernel {
+			qcom,entry-name = "slave-kernel";
+			interrupt-controller;
+			#interrupt-cells = <2>;
+		};
+	};
+
 	smp2p-cdsp0 {
 		compatible = "qcom,smp2p";
 		interrupts-extended = <&ipcc0 IPCC_MPROC_NSP0
@@ -2274,6 +2320,180 @@ compute-cb@6 {
 			};
 		};
 
+		remoteproc_adsp1: remoteproc@6000000 {
+			compatible = "qcom,nord-adsp1-pas";
+			reg = <0x0 0x06000000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 155 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 3 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp1_in 7 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack",
+					  "shutdown-ack";
+
+			memory-region = <&hpass_dsp1_mem>,
+					<&hpass_dsp1_dtb_mem>;
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&smp2p_adsp1_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP1
+							      IPCC_MPROC_SIGNAL_GLINK_QMP
+							      IRQ_TYPE_EDGE_RISING>;
+				mboxes = <&ipcc0 IPCC_MPROC_ADSP1
+						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+				qcom,remote-pid = <66>;
+				label = "adsp1";
+
+				fastrpc {
+					compatible = "qcom,nord-fastrpc",
+						     "qcom,kaanapali-fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "adsp1";
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@11 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <11>;
+						iommus = <&apps_smmu_0 0x0a0b 0x0040>,
+							 <&apps_smmu_0 0x0a4b 0x0040>,
+							 <&apps_smmu_0 0x0a6b 0x0000>,
+							 <&apps_smmu_0 0x0a8b 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@12 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <12>;
+						iommus = <&apps_smmu_0 0x0a0c 0x0080>,
+							 <&apps_smmu_0 0x0a4c 0x0020>,
+							 <&apps_smmu_0 0x0a6c 0x0020>,
+							 <&apps_smmu_0 0x0a8c 0x0080>;
+						dma-coherent;
+					};
+
+					compute-cb@13 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <13>;
+						iommus = <&apps_smmu_0 0x0a0d 0x0080>,
+							 <&apps_smmu_0 0x0a4d 0x0020>,
+							 <&apps_smmu_0 0x0a6d 0x0020>,
+							 <&apps_smmu_0 0x0a8d 0x0080>;
+						dma-coherent;
+					};
+
+					compute-cb@14 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <14>;
+						iommus = <&apps_smmu_0 0x0a0e 0x0080>,
+							 <&apps_smmu_0 0x0a4e 0x0020>,
+							 <&apps_smmu_0 0x0a6e 0x0020>,
+							 <&apps_smmu_0 0x0a8e 0x0080>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
+		remoteproc_adsp2: remoteproc@6100000 {
+			compatible = "qcom,nord-adsp2-pas";
+			reg = <0x0 0x06100000 0x0 0x10000>;
+
+			interrupts-extended = <&intc GIC_SPI 178 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 3 IRQ_TYPE_EDGE_RISING>,
+					      <&smp2p_adsp2_in 7 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog",
+					  "fatal",
+					  "ready",
+					  "handover",
+					  "stop-ack",
+					  "shutdown-ack";
+
+			memory-region = <&hpass_dsp2_mem>,
+					<&hpass_dsp2_dtb_mem>;
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&smp2p_adsp2_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts-extended = <&ipcc0 IPCC_MPROC_ADSP2
+							      IPCC_MPROC_SIGNAL_GLINK_QMP
+							      IRQ_TYPE_EDGE_RISING>;
+				mboxes = <&ipcc0 IPCC_MPROC_ADSP2
+						 IPCC_MPROC_SIGNAL_GLINK_QMP>;
+				qcom,remote-pid = <130>;
+				label = "adsp2";
+
+				fastrpc {
+					compatible = "qcom,nord-fastrpc",
+						     "qcom,kaanapali-fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "adsp2";
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu_0 0x0a33 0x0040>,
+							 <&apps_smmu_0 0x0a53 0x0000>,
+							 <&apps_smmu_0 0x0a73 0x0040>,
+							 <&apps_smmu_0 0x0a93 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@4 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <4>;
+						iommus = <&apps_smmu_0 0x0a34 0x0040>,
+							 <&apps_smmu_0 0x0a54 0x0000>,
+							 <&apps_smmu_0 0x0a74 0x0040>,
+							 <&apps_smmu_0 0x0a94 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@5 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <5>;
+						iommus = <&apps_smmu_0 0x0a35 0x0000>,
+							 <&apps_smmu_0 0x0a55 0x0020>,
+							 <&apps_smmu_0 0x0a75 0x0020>,
+							 <&apps_smmu_0 0x0a95 0x0000>;
+						dma-coherent;
+					};
+
+					compute-cb@6 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <6>;
+						iommus = <&apps_smmu_0 0x0a36 0x0000>,
+							 <&apps_smmu_0 0x0a56 0x0020>,
+							 <&apps_smmu_0 0x0a76 0x0020>,
+							 <&apps_smmu_0 0x0a96 0x0000>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		ipcc0: mailbox@9007000 {
 			compatible = "qcom,nord-ipcc",
 				     "qcom,ipcc";
-- 
2.43.0

