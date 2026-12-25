Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216152;
	b=qY5xPLtf9WzfllczeKN/M+WGJe5lYVkcT9K0FAiyN/RbHWjFyM5gtyE8t6rBKzcZZgjj
	 1OxGCg+ZLyaNdH9VsVVmjo31J6Lpu2VIw3XcQsIhxiLlOWgK/IloYad02b7RmAxiCPOgJ
	 134+VzpPLpYup2MJs1f6r/USByoQMSQHXLPDObpm90kn/aAJEgadoZXMXN+dl/Riw3DwO
	 4V4vh2EKrFv5YPM396+QievnvqrKl6dgYs9jSBu3d7Ui9Mtp7b5XxUv5VmpFlypisDxpu
	 1z5GM4SZfDftF5MY6T7LLaGF9SYlu86nhRTJ7OoeaJ+SyUMQwoJHP+iex7/HpHR6YJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216152;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=;
	b=dVk61hThZWYbXcV4h7rpBKE+DZWOCHCDnOgI0LkScjiayT4+/qjlodTWTNqw13q9mWpQ
	 XhdyXCVRTe9U1676Tk6jAB5q6bMuMJLZnecU5RxyPDjmphIgyaKzCu+oVnPebknyd27Ua
	 NuvO+pgoXV2sE9giOiHKKLpDBZcTSS4Fl9KWsw/IPHaAk+V7hXvRjD9HNSqcwSXOU4L4+
	 H8gM+HpG78oSCqH+bKJBjPQHOJPu/nVtVw247Lc7gnrIPgoGHGeB478UqJ1AtWXCTa7T0
	 SeNnsJG9AcI9NV5dkzhjJsr1ydVg2ndNf3hir2LfbuwQn2E+/43Uh+My59VIEW5FkGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P44z9MGs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnZLe4Ar;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9EB606A339
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9EB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P44z9MGs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SnZLe4Ar
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPG1QnC1737306
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:29:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=; b=P44z9MGsK7eU3kEL
	teTLc3uPTgunCOdORFo9iB5vBBzNdOuslA1tKxC15xgebgicvJqHP1xXZypVMvOp
	dWkBw/adEU9URTatQBJQD2EMRZ1Anu9sN4jn7fC8kUN+wAqVqj+sVH13i5jBr6n8
	ZhEagCJ0gj5Dw/bfZ1KJWUhpRGtEKlBl+GujM3OEXiXNX1VMRZVM7hi5e4GaKZGJ
	i7ZbUcsO+m460bLDDFBmslgYVxo4IvhPqlNfZ6kGpSABXt//drtp5qeA2+6ZOEQU
	eErlHBuzC4AMN2QqYeqALhsK0onKxw3sjqJ6ct5/Wq/cTZLdMguhH0UaFfnGpCmT
	XbIxjg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3wh46g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 16:29:10 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38d15a426ccso2468444eec.0
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 08:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798216150; x=1798820950; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=;
        b=SnZLe4ArXM8p9DYT6b9nr9A3LF8A+R9rlprm6IACiN25QMDoBQn9uyD/5gkrqlD6on
         Gy5AbilfpmQjTetXZ11Iq1ywTyXs8ursWntGmjhYXpz/Kc7+ODZAvN9YTld3JSF8LMy9
         EilmZxDsGjfaEvKKPFnz9q3qh6NxcgMCqowEVyMwlsJGkMWNF9SvmgvwE4y1t/igRWj/
         6ym8xyEbYcXudjZfX74W71ISPGCqX9mvjvsyj3FHlnpnGdf5/nfxxMiEnff4yTx1i5dd
         w2Iz/WjrYFNbbf2ciRJCwShTvBdqAzKuJwwNl6AoqM0NDlxX7n0MZgyEsojxATOfbrgz
         RXHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798216150; x=1798820950;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3lBBpWw6Cx6cE/jsZss/pCc+GUwtVQSlL06Ty7GGEEM=;
        b=cCTjcpAzSjcoHrzrUxCHADuLBG4QQDXxXyrfrz9MH0oE8J/7wXP988GZzl6hS1uHBc
         6caxFAQtNCRvup4cA2Jm70+0WFuanJRmxa418myaUKClpIKwr9C9XBmcqY6eBLCiFKXH
         16w1LtJ8Q6Lb4e3ksyu2Tlziq7VZ9PV4wK7qW8gYnJqDtxfBUVb6E4haNU84SKKObqrB
         U9yDNg20np6clV7vgvmMwHqmenG00dp1g8MKKW/gqVJE+Iny9lvI0krLdj9yEHY8b+Bb
         /GPEckKVbwND6qYoVVdKJM8jN6bjKyGWhE1LC2O2DfhqbihoAVn0mNbxZbNQm2MJ0hCy
         JWFQ==
X-Forwarded-Encrypted: i=1; AL+hErGIdrhRdC5urRrsyuYS9BIFoHqtwi2RyV9zWtBT5nhiyD/J+ELzLEQKho9ZdNt47rJKhXPNQl18Z+Kx@vger.kernel.org
X-Gm-Message-State: AB4q+uHMhrKTMgkCRxRoIpr1J7mG7clqzFRiWygRH+yFlUIxefyrvIfT
	UxPQchJ7VQsUP06XnCtVW7djiE8ewPKp3ty+ePyjktXSWyKfbzMZHE1usieQ7jpRwuvjq1dhiAg
	RNiPRZITlElcz1moTmgyUriRec+WgWCAUK3PSgX0mFQomORHBqv3jvZFWPhJoVOq6
X-Gm-Gg: AZFdTZeouDCbZn6uvJlaSP8QBqjZWY0G5aQA4xIJWrRG76g6YGrsQVPULsc6FhBaYM7
	faoklTODXaT1ILWrmz/3ToTxdhs7f2+NKpb4gsbuJUEXV2XrcXWv/SySUKXp/s8zmoksltHYZQJ
	EupwpbOee5SsvG2IMZ1hg/qySOZnL6BAz5HDV/5eHBixyTrejqapg9FAJcDRSQsPOZXbFFw4FKy
	73qK7bGYerhljuWUswOebp4aplqBWSgVQkPjfkWN2HH7YJVEKLaZscmk4ozIFG3fx+V1dxTQNSc
	IH1J0I8tw+INHPaJriPgjFzy1vNFlKVy7AMRgUOnmrm5lwTG5st0//dQW2v1dXUbeJOWbgB7oX7
	ZJn4jxAc2vkp7U03EVqDEJv7tc4pXR+7tIoKLCLPweBB0tCwjK4EPT33dBHzfwJ+kZO+0MnrNnW
	/6OYZP4P8zwhsUurM=
X-Received: by 2002:a05:7301:4b17:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38b148088bamr17940784eec.1.1798216149788;
        Fri, 25 Dec 2026 08:29:09 -0800 (PST)
X-Received: by 2002:a05:7301:4b17:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38b148088bamr17940740eec.1.1798216149313;
        Fri, 25 Dec 2026 08:29:09 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm59840220c88.1.2026.12.25.08.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:29:09 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 21:57:46 +0530
Subject: [PATCH v2 10/11] arm64: dts: qcom: sm8750: Add Display CRM device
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
Message-Id: <20261225-cesta-sm870-dispcc-v2-10-236c24399aea@oss.qualcomm.com>
References: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
In-Reply-To: <20261225-cesta-sm870-dispcc-v2-0-236c24399aea@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Michael Turquette <mturquette@baylibre.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        Maulik Shah <maulik.shah@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: BHwJdppz_ou_-f176iCymwx07kBwy3ux
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfXzrgHmw+54Q9m
 qoLpa88lQm3d41Swq8tx8scq4jRMjV4dcYpxe/SUIcS1OISRzsY2FPZmYZM72Nm3ue/d7s7ydj3
 +voyGW+JMxHbfQx77/XPk4g0/zlAVV5hC7bbvzmu+mayBc2E/lOd/H9CIp+EBXeRsdF7MvlX1iZ
 8w8ecdmlTqYVLKzQDzRrTfF9EqKrsV7LGIhQ1Vdc6OCCLiN+Hfbz408VdAnbVPGT2sIiSLDuNEr
 MUo6WjGnmeZcxUQfmdsFkFQcqkkeOldBXw/bdS+w64pwk5PMlLjVvDo7ZQDqpRiqeAGvnUB5TWl
 C+HHs0ut86NHu0/E65NPV6vZenn0Bn+KPwufYVPcD5jGoq9rzpNIQafQgtVQIOsVQ0idXNTuU82
 C4fuAsUOeP3RxcId/688sbou/OgnViD4iuFPU2351Cu3SD/eaEtNYGFVfBjGFbaH+q7uxXyFisH
 rJvdAMe3WtUXtwRo0gQ==
X-Authority-Analysis: v=2.4 cv=R5OWitRX c=1 sm=1 tr=0 ts=6b2e99d6 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=LIzI2DEfONJz0_dOEVsA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: BHwJdppz_ou_-f176iCymwx07kBwy3ux
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2NSBTYWx0ZWRfX96U8uzTcWGNk
 UE6E3Qyl7N7a1jvd+OjM6NFUPw8yr45scohg6gDmnA9/qqeBqpRi/SyMY0bK9DNw5WRoSk4UmLV
 LKNzvG3UdD0oGawEz7npYXSEeIw9wzo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0
 clxscore=1015 malwarescore=0 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250065

From: Maulik Shah <maulik.shah@oss.qualcomm.com>

CESTA Resource Manager (CRM) device provides DRVs for global and local
resource voting. Add CRM device to vote for resources needed for display
subsytem.

Signed-off-by: Maulik Shah <maulik.shah@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8750.dtsi | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/qcom/sm8750.dtsi
index 798936179cbf4ec7e7932e11e4fb823b418c9abc..a8e94e222f609175a3868a347ca7d7c94e3b4890 100644
--- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
@@ -4007,6 +4007,22 @@ camcc: clock-controller@ade0000 {
 			#power-domain-cells = <1>;
 		};
 
+		disp_crm: resource-manager@af21000 {
+			compatible = "qcom,sm8750-disp-crm", "qcom,crm";
+			reg = <0x0 0x0af21000 0x0 0x6000>,
+			      <0x0 0x0af27800 0x0 0x2000>,
+			      <0x0 0x0af29f00 0x0 0x100>;
+			reg-names = "drv", "crmc", "cfg";
+			interrupts = <GIC_SPI 703 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 708 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 714 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 68 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 96 IRQ_TYPE_EDGE_RISING>,
+				     <GIC_SPI 249 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "drv-0", "drv-1", "drv-2", "drv-3", "drv-4", "drv-5";
+			power-domains = <&rpmhpd RPMHPD_MMCX>;
+		};
+
 		pdc: interrupt-controller@b220000 {
 			compatible = "qcom,sm8750-pdc", "qcom,pdc";
 			reg = <0x0 0x0b220000 0x0 0x10000>, <0x0 0x164400f0 0x0 0x64>;

-- 
2.56.1

