Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247289;
	b=B+NfkaIwv3SDNN87R0LKssU6qtbabISgKspRfSwtXnr8k2e1gB5J1Heo4yDD/al+EdzE
	 tXM+RCT4d4ldewXguINji79koi4OqJjClKAVzmn4Rdhi1eLKZCnWR3kWxvBmSuVNIc5HO
	 QLHrJtq2wfDVmItWy65C0gopzz9zlKgd+c9IiRzi3bbtjywEyWfYpfvgrmu6PBPuKvcRS
	 nzZP6SnKvVVz3UrajZJ5cbd89ctlcUF1bJrn7+6jRrlUMALN19dfqjc8LFfa54J9+AGu9
	 t4v47oDcNLH9EmAUE4VWKRhutShV+1f2OcvvJEP33DQpHqiupbK/V68RanQswtGj09Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247289;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=;
	b=PPpHYJ3lI+R4xSvyk2vlynW4hDKELAGJ+PFDcLoeRuNJ2fIAyDtw0s6oDUwam6VEyorz
	 7emXCvg0KoMt6yoX8PRGPRjvwFEBXuqqf8JN5PkZMy1SF++gi2U2uAutZ8D+bWVcBdFeu
	 iuXAm7jByHBq6Fg3qmoekVeTP853yMOtdaoUFBLCW3ZIMRVtUHAu/Ng8B+w4OKKYKA4Uw
	 pznqsIMUgfdPq04tiK2ZcoY1vv/gKUxu2eB/YK5QKFVLPnZ/QHay5+CaVjHJ8hxSR3c6Y
	 CTRKXLhBbRDVE2nH0CB4XN0qX4CrSiy29A1gX7PO+qhlnJTT6SmLf2yuElO/Ywx7Z+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yv7Kxetz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eppVmBrY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA53606A6BA
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AA53606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Yv7Kxetz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eppVmBrY
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHFT61994956
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:21:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=; b=Yv7Kxetz0Uqm5s71
	q84vCZhoBP6AFqV6piAs//XOy9LpJXfAJpJ49IQcOkocfTe5dtSiNI5aFRw5fivO
	UQMH2tq2EYq3ZWYPdU3dUMTyS4zZ0TBSp7nsC4mkpWPGCF+d58LTSwG65tAsJaNC
	haXp3uQ3TZmmHcrZ+XeLoERiIvLhFzHvNCC5NZ+o4A9KCw69kOx/EX4ucuuDeBJ9
	/NMqA6QjoYYwHAble73WSrHFe6bJS9wPO+oKSirjDM++wTrxF1b2uYw2CjV8ncKK
	h1YAwac+OxUnlPCiE52nZkkVwP+BDxIrvdL2ZI0r4RRI1JO0pebMnH+DFsZ8yFWB
	zk0LVg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw0r3g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:21:25 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso2563473a91.3
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 03:21:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247285; x=1797852085; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=;
        b=eppVmBrYlqBfwG6/cilLXj5doYU9uKq+A1Q49TQv3Uo9p1i9YUGMV/dP+jKxvJkWBh
         FBsQiorJqEJjezBffG7XL3bGKOW81raYONeoUaOVtATTzmJjLi+JBD68qTsv99GUWxHY
         S4HgaQhOFp9DPa+IyIKz5ElhDzyw9HWRKqIIyPX8VEsUMPC2vDzZd06u7OxjmkiDX/qu
         9fqiyJR5wylxoLR33Lj7oYWG4b7gfJdLRP7ncQnKwPeagK/FedAYcN4GGu+CCcm2CxM1
         7mxf9H9HAf3NS2Ass2J8ShUzI0lz1ZaO+4xjrLg8Aqf/34ef4T+mnORfw+Ak5K1pZDtb
         91yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247285; x=1797852085;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AIMIE27JOUwq/Zh7DS0vre5lZDYzdfTqeLTCN6SjO4Y=;
        b=nZzNMWSH03aXItbwdfvq/riESpEZyZlU/iTkcF+4KNQ/TnVwvs7tc/P7I5KIW2jBIA
         27EqVIMNgds11nOOi2pzx+etRBv+d9k+sq3UXUSOm12H+luTtq5jfQR/yAC3DJ6YcVDV
         ylfwEzpQPDpdmuBdkJSgjhiQbEvcygJmxINeOWkMB+aoAdKH4aXc3Hcmq1JGu+9olOG9
         0HuUbcEoSmJHUMkdNEB5aRi/AhxLWNAFURRsNQC/vxDIhRNx+a8GC3JakzE+y26Nm0EA
         Tjupn09kagLdnPmQyfgd+SnZijIDg29/p+oPmPACbcwomOM70R0h1/zSY/1M+cz5L8Fv
         HODw==
X-Forwarded-Encrypted: i=1; AL+hErH9c7LOykuk/89wvPCpwkMD9yYu49VIDIdbL3SIywWYfphxT/aNjIs2pltytgI6CGv7K+IbodPjfnfw@vger.kernel.org
X-Gm-Message-State: AB4q+uGwDLlYw937y6qW7pcGWd0vm/82KoVy508znhsvgROLKMdOiC9r
	CgkHlNSa9fzIFd8psrWm+PHMQ/sNMImtZcwzYNODwYctvTtHuh0zOODTqMwRmjfDdhFgKWw0N9t
	YwTJt3uonbU0p8jbJ7BcAPm+9fQO6ifh71MxhniRmiEjSx8/o2iIcGKx0pn66g+vV
X-Gm-Gg: AZFdTZeu64k9cKZlSg1E1RWOsEzfsWYBvmHF+1TrfHmn1Pl+kUTCI1GtQNc1IEMHBuF
	2kdYAgjW1vmJemG/OT1oidw/mXRShQm6lIwFJcDfbiUDWsqZy/Nad839yg/LlYqm0Ygw3X8w2E3
	BI1Kp7RDKw0Hrl1eCTNTEvtXt2RJAixkfI65KWi74nv9Hws+XQ+IeVSdYIZP8Fw8mkcMlV87Psf
	wTsgjdw5E0t+XCCJD/FnWHngamkWR15dkIOYytsoSKskoLRRpdAKzZmDvlz8omCd+pZxr4/irGe
	njS9Jju19o3/4XS9moPRLjgUo2DXGQenfb9tjqz/6Lx4ePdfELqLy1oTPTSPv8jKbsDyTRdbqIE
	q9Nb13jSFeItTUF5fnImaPQANnjDhH8JRtVjpIhJOr2jwNNImCawDizuoNp4D+2zJ1rp6b6lELp
	SRvjSZxgPP
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5277315a91.63.1797247284934;
        Mon, 14 Dec 2026 03:21:24 -0800 (PST)
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5277290a91.63.1797247284500;
        Mon, 14 Dec 2026 03:21:24 -0800 (PST)
Received: from hu-mchunara-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm18164202a91.11.2026.12.14.03.21.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:21:24 -0800 (PST)
From: Monish Chunara <monish.chunara@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:51:11 +0530
Subject: [PATCH v7 1/3] arm64: dts: qcom: monaco: Move eMMC CQE support
 from SoC to board DT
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
Message-Id: <20261214-monaco_v7-v7-1-75d69e816c73@oss.qualcomm.com>
References: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
In-Reply-To: <20261214-monaco_v7-v7-0-75d69e816c73@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <quic_tingwei@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, ppareek@qti.qualcomm.com,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Monish Chunara <monish.chunara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797247275; l=2607;
 i=monish.chunara@oss.qualcomm.com; s=20261028; h=from:subject:message-id;
 bh=A1kKJ6M6WXV/cS2G6squNGfys9xBDBPNlWInnR9b2OQ=;
 b=LP/+ZyR2Ltte32QB5jbdFy6KODrY3yKotMDq48won+3ZMGcCWjMkmHga++7CkTMb+nA6RXHZO
 Jgo0chIl6q5C+dZz9BEKh0xesfSnCl9MLXVS7+s/2dL5lwX+3CKwU8Z
X-Developer-Key: i=monish.chunara@oss.qualcomm.com; a=ed25519;
 pk=R2RFu13c+46gfzaTikqwEg+aoiYYnnwa2sLE2QOs+lY=
X-Proofpoint-GUID: 1hDOe2nPN_mXlMtMjKN1NJWkJpRhnILK
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1fd135 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=aGigY-oVRoDAAVteN7sA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 1hDOe2nPN_mXlMtMjKN1NJWkJpRhnILK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX5tYl8SHj+/rq
 E6Oi/cYHQzH91WPyPsYP7luegt2g2+IQqgzkZ7xokJCX2KFVawyaw0TIfU8xieR1vr4gobzr+4t
 u3bFystl2dma3l5u/ESdFI7x38KpRqGo3/gxcroyDIWP/vqRCsgFPv/WmThBTWqSc9zG+3ylYKH
 749d2m1F7dmufC7ei3o0ObhQYsHE/3Tn71yu213rqQQZ6TMMIgpme0bot/f3V5m01SpoljWrAT/
 TKXX9PoLZy3eJGyk7Ccf+mL7HeR79L325c9HS8mjffQBzMlnKqM9lRprzzW/oqGRaGflMVUMSi3
 ESQX0fWA3mpCKoBnJheVj92IlJCaU2XxGQDQZoCcDHsdt3EPNBN8nukEyjgK0FLEpJNdog5JTcU
 FSVw5qeSGx8ApPCCo7v8Ad25SYRYFd1eJz3kw4dNmR1bwHukmn2Qe9gZIs9Uxqun2mmZ0CJGFTK
 CY3w5kviZedEIntWcXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NSBTYWx0ZWRfX7R7DW1ZIODAj
 zfXDPupXN1WrQDAZSQMQ3D/q8bUoK0h9pe6CJSoT+TPZTrLCLze89jOZ19u1J83CxrJ/y9a69Ls
 sCxtXou52dbE4DTKnhWiTsuqJptUNAY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140045

The Monaco SoC SDHC controller supports both eMMC and SD cards. However,
the 'supports-cqe' property (Command Queue Engine) is specific to eMMC
and conflicts with SD card operation.

Remove 'supports-cqe' from the SoC device tree to ensure compatibility
with SD cards. Simultaneously, add the property explicitly to the
qcs8300-ride, monaco-monza-som and monaco-ac-evk board device trees, as
these boards use the controller in eMMC mode.

This ensures the SoC definition remains generic while enabling features
correctly at the board level.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Monish Chunara <monish.chunara@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts     | 1 +
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi | 1 +
 arch/arm64/boot/dts/qcom/monaco.dtsi           | 1 -
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts      | 1 +
 4 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
index 395489c65242..974ad3250ada 100644
--- a/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-ac-evk.dts
@@ -761,6 +761,7 @@ &sdhc_1 {
 	vmmc-supply = <&vreg_l8a>;
 	vqmmc-supply = <&vreg_s2s>;
 
+	supports-cqe;
 	no-sd;
 	no-sdio;
 	non-removable;
diff --git a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
index dc2ef7e5b061..da2d9f613747 100644
--- a/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi
@@ -315,6 +315,7 @@ &sdhc_1 {
 	mmc-hs400-1_8v;
 	mmc-hs400-enhanced-strobe;
 
+	supports-cqe;
 	no-sd;
 	no-sdio;
 	non-removable;
diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..372671e31cb2 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -4899,7 +4899,6 @@ &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>,
 			qcom,dll-config = <0x000f64ee>;
 			qcom,ddr-config = <0x80040868>;
 			bus-width = <8>;
-			supports-cqe;
 			dma-coherent;
 
 			qcom,ice = <&sdhc_ice>;
diff --git a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
index be850a23472f..54770aa7376d 100644
--- a/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8300-ride.dts
@@ -721,6 +721,7 @@ &sdhc_1 {
 	vmmc-supply = <&vreg_l8a>;
 	vqmmc-supply = <&vreg_s4a>;
 
+	supports-cqe;
 	non-removable;
 	no-sd;
 	no-sdio;

-- 
2.34.1

