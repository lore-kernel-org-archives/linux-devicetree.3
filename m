Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528089;
	b=iPS0Y7lVxdC0Q1b9QuApu5+N0QDBLaezWAgN0hHkuc0At2D1KOud9hhuVXYV+6oPXQZh
	 OYDOWHQxuQ1VNQWnIDxtkqKJvameourStDB6AuIqHIRUduW3Tw5sdgvkNUWjNmE3hJ/Kj
	 k+bir65WCepQTQ9BdHTq7ylokwcLgHLIl9lBiZxogZtjufjWHB4K2ZTYulAEsWfCZtQnn
	 i5s4nFpUfKLr9GZPmZfGSyRX4ZzaX4jCcCEy9F94z+lSIsvYWrkYWuFaiDT0ov2dIuc2E
	 GrB2rzXEEC4mEyVhJ5Wd0ElCBbRO+8OPVGstLwnDdX9auPsLAAHCgzHwh/436Nx6Bbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528089;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=;
	b=NcFOZRmSLy/SDsk7KtGIaDjn2VMHX5UOYniUWb+BEUHMfhGyrYsvDHcjr/k5e/JcT8Pl
	 F9uxDBOnPnHf/a344MyQm7m1KdtqB6JMiCP6naDGkI7PMrNVmvPv0jswHlgrn1F5LKEex
	 NfUc5xSfyqmoI4sMvidA23jSt+NK1XdfY3WSHnR2HnWa6XuQkwEuxqQqC3/bn55Q3GsY4
	 66j129eOLsCZOtb2jCO3QkznJtaVr5uDvBZL05SX08qAqZXDd2o2kWazomdFo7UnLkm1w
	 ZcDccBe+2IHguZkqneUtv2YUjH+/BZRdMbTDtMK47JypFr8Fx1vBjADNiYyF769FX+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TR9h2Y5f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBjYf8of;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D081B606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:08:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D081B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TR9h2Y5f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UBjYf8of
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mAmZ501746
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:08:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=; b=TR9h2Y5fiStmsmI6
	rG+0lEw+vAc+oBlfHDKqDX4u3HPvDYiYF5guR2INf3+x3HDRjR42IKJbKd+KaB6+
	mMNLS260IGtbgZaa5qpJNECN5sxbQTdYU3vnZCJVxsOLcz2GEPzxscMdmCLB6N1N
	fEyCII8SN43GXmBlHoPthn7c/jsAX7PSC16UhTuDZSl89GIWygz4rZ2TZmlkVu/u
	OB+t+sW+rmW+UnssizzW1Dxj6hHp2oYReN0oCVNjO2DEVWuH54PNKXs/Zmw0+X3u
	3kq+kL7BZVCfIfDsJktHgUL7OYajgx3JfKSSjfCQ2Fw/RGA2SRIbaB01SiqHHSpR
	FXIR0g==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstspr3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 07:08:07 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso3496918a91.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 23:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528087; x=1799132887; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=;
        b=UBjYf8ofuCmJrWfD0iM0bSqKWKh/enyZXpVTfCPUi/KanraIMnJnN+roEs5bahQLMM
         miY/ceUYce2mS5YLFMwy0uazHZ7I88Oo27Snnepjo3usZ+lr11gGK4zeO3AuNxad7t7J
         JrPONPRMqnIjnii41k8S1amGgz9EOHC7Yfk0SwHJ6fUP7jqtTiGxnv4XiE3xPFfHI9/7
         YeLA4ls80FU5pvcs2taNB+dIwefjwMKLNtlad+1DFn6X28UK27ZS03MzEHtlC3NSb3sf
         BaXe+Q5I+k01KPh/fugWDeERwKsh69lNHcLfQp+F4XWAT15jVNPxtAB8Ndgn62hp7ypc
         pvag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528087; x=1799132887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ze2RCvqGFzMpcoDbPZgtUDKcVv/bJm2qmlVP+zpC7eA=;
        b=D3ZM3NT71SE03IjdvIONpnYQm7GsL2Q/Cx/XTkZMi3cwX1iSFJbpZvdmxryrHJutzr
         opc7VhQLmWnYZGxmQSO15KMexWmhb9vA/ak6sHWzVTnulo2VCys2uKhwqlJMqyqc7fdM
         BKFSMeOYEhiQIgcvuoehXXBLEOTHRtegHNkE5gYqG5/1VMevGp4liIs48R0vUQhFRs/5
         Sks4H8zt8KJ2qkcAt6DTOOG77b5EOz6/VgnE95j8BsM3mQEDiyGpQEatijNNzz57CAkW
         bc7p5UbnzHkNcm9vv9sBe8Y7g9OjbPV7/ViJ4cmCeJIA148zzSogukv7LkHjSl4ytUDi
         1f6g==
X-Forwarded-Encrypted: i=1; AL+hErFZytM9eXuI6dQByv9NgEn958qnMpyM95Nzn10MHrjNG4TIsToXcdOupBnFr5ojO6E1RvztgF4LIZsp@vger.kernel.org
X-Gm-Message-State: AB4q+uFWR5RDi1+76QK/iKyeG+nkvfAWZWyRU8pf6D01mj94e0cqJ99+
	bit7Bt7jkjZ2CWZvoJsdM0MIxJbhpaHWIDEmYbhLXulVOnUeFdPumYPM09KxgaJUceTAepOCvjh
	/Rcxz7Ydf5Y8LgoorM3KdAMLIPr4xaQMUQpK2x/o+jmmVody/Ana40EyaFmzBytj2
X-Gm-Gg: AZFdTZdfjhfbZbQXSMCGbarzDSGnnRe+rTKafD6ymdZ7ROqX0309Le2n3ZPX3cuuIpR
	tA5Iwk/Wo4vJWIqYzGU8n5rZUGfgtomPfFWqm7QAil0XxWA7YMJN2eDk9u+cNKivAm8eOZCkQdF
	0FdOeSgExszgnNaavMZwezGu5CvUT1N4Zdd5xhxtan/SGTD6UJZCK8NY5KekZAgqTbLGyUu6Xb5
	MElqAeDiwr2mXze/aSNrMkKY6lWzR4Pm80G28M9JBT3TG132t0O2YS2QVvTahHH+xbQuCkhBry1
	tqn/SW4iOWCRgOmVomN1kZ36grId8394Y6lUZ6cwAilmN8ltzYnABC81tdPyYvNuleaQ5UBUigu
	WcNCSYDuAp7l5MWKbW2c6v8yGF2gwp6DOcpCmbR1HyXH0oO4pSMpvPgO2QLxJyMrc7KSJs45qsA
	UUe6hG0lvye72L4jkH
X-Received: by 2002:a17:90b:2f4b:b0:3bb:a7c5:97eb with SMTP id 98e67ed59e1d1-3bbbb488ed1mr15685760a91.11.1798528086820;
        Mon, 28 Dec 2026 23:08:06 -0800 (PST)
X-Received: by 2002:a17:90b:2f4b:b0:3bb:a7c5:97eb with SMTP id 98e67ed59e1d1-3bbbb488ed1mr15685739a91.11.1798528086320;
        Mon, 28 Dec 2026 23:08:06 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:08:05 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:22 +0530
Subject: [PATCH RFC v2 4/6] arm64: dts: qcom: sm8750: Add TrustZone
 diagnostic log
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-4-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX+L1uMPN+Kbdi
 nt7/w2lenZQgxzPLbbq6qytnrpdKuQts1n9PchDX/SLRWCKrU+/+uGVCIDT+JUfQqVqkmCIX9sE
 nGDk5fpfd96w3Tq8dJREI4hLlU+glCA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX142TI/4M10RY
 +r4zRvC1CyOV37sLfQFOidwmZqXRAUjkQLIGxRMyXL1draEfy8jZFbTA1oQmT76H+ZyrvxXdj1b
 SZsvQdxIcrqnWQjXdwC3UW/C6iIqnpFmRJiuOGbvrHiVfmAknEB0NoKf9M8G+Naw2uiOlNoaxmn
 cmLLXLBtW+4tzZJCuo4fiVfHsgRz5jcmNTUKqr0HDb5W5pcCu6QOKGQIb3qi5L7Qq9SJTV4YZAe
 n1Qmq/Fq5keKG+V/NRLHCrmNIXiJK0LxPDTsagkSStSUz7j1JLz7OF6mG+4JjC2k9LQDSATzFRG
 ACn0exAnF1ikM1xFhLvGro6NOBY3QFREiEdC8wx2Z4RsHIHdGsUuypFSsAXcf2WnebazPxzNlb+
 GlQa5JJ/B8mj41KdDIOHAWkV8H9wmP9iJYZiixGQpi47p3msclEaEwaITD//dEVXU/cjZ/PMDwW
 Uce3UjW1/eB+r/QJXkg==
X-Proofpoint-ORIG-GUID: CDzHifr5vdtZ_Kdo5lfSIFVonq4V83UF
X-Proofpoint-GUID: CDzHifr5vdtZ_Kdo5lfSIFVonq4V83UF
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b335c57 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=rlOcZcq0cjlgI_RYL5UA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Describe the IMEM location containing the TrustZone diagnostic buffer
address on SM8750.

The firmware-owned diagnostic buffer is 12 KiB and its address is
published at IMEM offset 0x720.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf..d467a50d0940 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -5777,6 +5777,21 @@ tpdm_swao_out: endpoint {
 			};
 		};
 
+		sram@14680000 {
+			compatible = "qcom,sm8750-imem", "syscon", "simple-mfd";
+			reg = <0x0 0x14680000 0x0 0x1000>;
+			ranges = <0x0 0x0 0x14680000 0x1000>;
+
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			tz-log@720 {
+				compatible = "qcom,tz-log";
+				reg = <0x720 0x8>;
+				qcom,tz-log-size = <0x3000>;
+			};
+		};
+
 		apps_smmu: iommu@15000000 {
 			compatible = "qcom,sm8750-smmu-500", "qcom,smmu-500", "arm,mmu-500";
 			reg = <0x0 0x15000000 0x0 0x100000>;

-- 
2.34.1

