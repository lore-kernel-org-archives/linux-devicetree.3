Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796279855;
	b=o9QrvbD+uZfSDII3vVscpH5IjlBa7BypjhXlDFZmie5TqtssT6swsEYLoscEyZa2Acp/
	 R/sMF4Yh8hHIXOQkX8lajDZUB9oMVa8zOGqnBCzi7hwj6DEiObCLpacAJk6D+wL8u5Grn
	 f29iQ9NLdmHTxJJPtMuqvuma/c+BKe9P2LsqJ9THnNygiV7NyIz81CV5vtcNg6UMrY+BX
	 VGuAZd1tn4qmjrUh4fOirvDtftxBq5ctZjEcAmvMipa5blp3HcTCaRRmj5oyfZllCvJ3T
	 TldRSFCL/wOvWkXU0lNxcHYX5JEB2GVYrLcE8gS9dUE1yn82F78WNYt4zhszWrLlr7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796279855;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BH+44kbkFwCY0b73R0AemRC1xb87RX9YCMlZpaiOoeU=;
	b=kxubspoeW81dpisVvvMR/fC5whmIelvxzQw/youwFMWfRQvylwbSnZTG3lJRsW+ORaGC
	 m0sa7tTMRu9CTWBGfo6gh9N1GOovYFZ+q+f35n0SgXKSbUu5U86YqddkUFB6JjJTGrlIy
	 HCckYJPsCs3rscm6LuybWHwB/P7YpLT/K4XbK0Iz2jI1RhwaTlmLwvbUDo0AbBT8FRapd
	 raf2D2ClMcn4RCqAh1cj4lMTvRGmoHIJ5s+HkQEVgs7/DpucmAinfNe05abczaiXVSaTt
	 4x+Gah0Vo1NF455RrS3JTb92CaxWVMpH7gNlOg5kX/ltVBxIvN8gXHZopb1Fqp+fwTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EEUsvYQI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwH+JH6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95049606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 06:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95049606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EEUsvYQI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HQwH+JH6
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3364t52190868
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 06:37:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BH+44kbkFwCY0b73R0AemRC1xb87RX9YCMlZpaiOoeU=; b=EEUsvYQIKbv7myDM
	E4WpJITJZB4vVDZiYTtjXjzX6p3ugZZYXL5JXFCfXcs87TJ2Jh/u8LbG038E3Kw5
	63rWki5ILyFlX+qXglWrO+OG6hlkwAfNR4kru579gdFpxHKIh4AoGvAZ7MnzWCjO
	rxUz+nGSCnaX85TIM77yWrLEsZp5KpUJd+BtNcXFjB+WOYLmgPqWP+PbGOc9uqBi
	6RMnreKEfBAOPjT++c1kvrtty8CwBY3zNVg4Gr0/j6/OI5HDofK7x1FeqzdhkL6r
	4vxzsBjbWhYhoDzwRzpbxO64AaLlO638Yy0/4flEi4v1k0cikAinNLpdgLn72iI4
	qilMjQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamypbp1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:37:33 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-384c78aa0dbso16981406eec.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 22:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796279852; x=1796884652; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BH+44kbkFwCY0b73R0AemRC1xb87RX9YCMlZpaiOoeU=;
        b=HQwH+JH6GZEOomiPY7w8+IF0pxE4qceRZbJEPV9fSZYMIyWwxjMiBXDCJyXBFU489Z
         vEz5mLes01aZFUIsdPI/PTJt5MIbK/1jKiWL0bU8LAX69J3wP3Alo7R+qt4YOATnBieH
         TE29UOZw33KNp+SwZTBnzFldjXxmFbuDbYUMq+ujfQfvz/20lisoD+jTUnBMvpMbgvVS
         1JttOYn4Sat+TirTTG2kebxvOeZumN8/SgvZlUmsdrkQVnd+VQU95LF0ZuSqzGdjRtzv
         dfowH3uWo0lgUezC/SIqGfO8JZGHAYW6vVhz7OO7NcKdUZVSTZHXGYxFkowABM2nnaHE
         mhxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796279852; x=1796884652;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BH+44kbkFwCY0b73R0AemRC1xb87RX9YCMlZpaiOoeU=;
        b=rMtTf97hKk9AgzwTLzTwfJh3VXu1QmuUGpjJ2cXWACJZdDBfmWAKwYOTPGMUIXl0SF
         FgU+lkomYyeDb/3+Rq4EZQANQS5xRvPNzKqnddsuAqPEze8K9tVhAxqcZP29LKEhKIMq
         /7ARV17p0oTVYXYCDiueu0RSUUkn+ghvDzQv9xFmoY1nez7scK+Hl1IkBYALxWyJrYRN
         3FBfNdwnnBMtXkKZPPTssa6842H+tK6d2B+/ZdDVz/CBnC3yGHOy1e7tOZvULqN5vLud
         YDfMaGaN9LEEelqJWVixFnh2NTn/+LOkNAZxSVXYcRaYk4AwnBhK3scBbRcvJKZk/u6j
         Z02A==
X-Forwarded-Encrypted: i=1; AL+hErG5bPeuCsVwQUiEN0tQbzfN2G/PKLbBV/3SXfR783f5bO7igbEBBeb/8OolBR5Nu4TAa5tIX3rq+DDr@vger.kernel.org
X-Gm-Message-State: APuU4Z9TE5a/pZ9Wq5lCgBMVxkwrkJjvJ9DIYzl3dsqqeJXOLFCTI11T
	x19+cMUOuuOX6AEZYr7Lx8Ka4FS1OXJS651SzVr9yNnzTJiaOGa6/q8Ma0hwxtS3pkXkT8GuNBZ
	SL+F64iEUIcVJPnxb3pfpNhTEHU8AoRyb5NeYF3fvNFo0URQVGqvWaZKnqooOHzwU
X-Gm-Gg: AZFdTZdHKVp6jS101Nvy0NHxtSV33GxW31SP7wsSDqyIiI5ZZKLYqSVAys75FmXIRMK
	HBySrnPvkpCjw0Q5CbeNMUnfSWb3Hwgr/0REuCAX1RSRuSktvir2Wv0G7LQcCtkwHGekzJE9w3U
	aSBYRM428aSIkmTrU9FRByxSExdZ2EuRka17qbDt/Qp513mTMqFSZ6Cd83YnKTm3kBU6W/YLDJY
	3ip7mg7d6rYJPAluGi/E7ejsRo5nI/h8kgOch6/xFCFAPyE5yMZzgGQQLPNj8uXPWO22qB0PE4N
	aKNoLjZAYUQJDsyVb9x7LSMvWjtlg0yZy4jJFEnREN00mhCI1EzXgreXc57GjDbJUCnjFYVNCqB
	iMJ+CwC/KqBuakdb/fBXNh6aQBaXtaMxrtU5yQb1+NYMJs6j7QNUDIRMdMUDSQ2HJ+68Eletdqi
	wWvjgvYP2sZH7Duhw0g1hLqzwiAhTXWxh/ncxQUgl8iB+YehmP0s5kmJTJibs8fTg43O7b2l2yG
	DMQWOB/yydm
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr34071929eec.11.1796279852371;
        Wed, 02 Dec 2026 22:37:32 -0800 (PST)
X-Received: by 2002:a05:693c:8953:20b0:386:a70b:75dc with SMTP id 5a478bee46e88-386a70b7837mr34071910eec.11.1796279851791;
        Wed, 02 Dec 2026 22:37:31 -0800 (PST)
Received: from hu-kathirav-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aa203267sm85547502eec.0.2026.12.02.22.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:37:31 -0800 (PST)
From: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 12:07:18 +0530
Subject: [PATCH 1/4] arm64: dts: qcom: ipq5332: add reset to SDHC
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
Message-Id: <20261203-ipq_sdhc_reset-v1-1-eaf221188ac8@oss.qualcomm.com>
References: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
In-Reply-To: <20261203-ipq_sdhc_reset-v1-0-eaf221188ac8@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX5U4mwUj9O5K0
 cgQud38Dxqsv65C1CY6nfREkwVVUZ1vcs47QOkcCgCbCNQ8eYE659ODTjaoWTmSrP5UviPr97CS
 L/bV08viMg7TnN7InjvqUVqLF9vI3rM=
X-Proofpoint-GUID: 7B_QN1FNsrpiGtjyYaLivdNWnYHglAZB
X-Authority-Analysis: v=2.4 cv=U/8Hnuru c=1 sm=1 tr=0 ts=6b110e2d cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=v-amYK1IqqXJikkxqtMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: 7B_QN1FNsrpiGtjyYaLivdNWnYHglAZB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNiBTYWx0ZWRfX91VV34gkNr1D
 Sv7WQJzu3HFl3cEpvoNfvgdU9dpvgGU3/75IFv10ErWeEB1PNs7twPuMRya/TskqidJTaMjTXtP
 Wxie68rwSj2p+SxY5eBe/EKF66+SNWGu93LYtM7/dSIygnCUD2BY+9ELfGTgK5ebVm23O/T2XYr
 t/tIZ03AYyHD9hulOQtzrMlme+C1ylhIJrFR+OKRvtzye7ohlpTktaV90M0ZnnaXJji1qlGmLxl
 omAnxNt25p2S6PqKH/6WATU5qfV8xaDcuzPiL5+actLYn9LqwcQE6/+7A3Ma1ZVH9GbgIdp0rLy
 M7xW6wZGRXFRSDFNr8OSmAfpnqMISOkPsuupjlTPFifEoFr3tcNM3JufPC/1P5ufoHUtXuttHp3
 1rreAGp53W2ZfuD/i64v+nT/ZTueWf52MburL8pJyFOBmaHtotAidVrOMWkephksW0rr2/IugE0
 QsSlo9LEL/5/dQxKFRA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030026

Add the reset to the SDHCI controller node, so the controller can be
reset to avoid timeout issues caused by the configuration left behind
by the bootloader.

Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/ipq5332.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq5332.dtsi b/arch/arm64/boot/dts/qcom/ipq5332.dtsi
index 25c32e966de9..d0347de71f18 100644
--- a/arch/arm64/boot/dts/qcom/ipq5332.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq5332.dtsi
@@ -383,6 +383,7 @@ sdhc: mmc@7804000 {
 				 <&gcc GCC_SDCC1_APPS_CLK>,
 				 <&xo_board>;
 			clock-names = "iface", "core", "xo";
+			resets = <&gcc GCC_SDCC_BCR>;
 			status = "disabled";
 		};
 

-- 
2.34.1

