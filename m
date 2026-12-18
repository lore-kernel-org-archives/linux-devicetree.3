Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591132;
	b=PlJ2ZactAHuijrKVznk40UHsHe84NJoVLv3eewLJt6jD9KR/HuY8ZnC2fHkBepnlbHWc
	 gRtPKet2vEWH2xFdvx7vQiroMFQun2nk++66azYzK07wIN1aoABfCYC11a30GHyZoQawD
	 AoF4yik74An+ao7F4jE9d8TU4jv1W8eoiY8TtOaV9g/qFaECP1qbJlksvtu+8QfDxFMgp
	 rPUV/8Z0SWUc/W1YvqJC7Z8TrmTl99BKliRznC6ktPlFDtqNwfHu+Nb18UXV5XEz/2M1s
	 uf+2Okrjhfc97zJD6P8OcCG6ShFu4o+chzEiIRS0CNCPOp6g1wVRWUi0/whfp70//0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591132;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=;
	b=NbmylELQh7/KoieVrYLiz9JIOOOZTrWxxXCeBjQeqWzlC+w7w3Vh+ONtx4WDNY9sfbve
	 zm2DPEUKjAu1Z/i6eBsASZlAZN4xWxJ/HvG16JhrX1p7PT8MMT3KTURg0xIwwepnhOkic
	 Bbj5l9X1yYq2Zvs9E7xAR0ahWhkwEAyFeXUEkhqD6l6uvN+7WjeH2iqWRbnvoKjUSEs0m
	 5W7yTYiounPsq9AaKqzHvVvwDxdq6IT4o0U7AnDO5rw5r1N0gdP7fjQllEK7QjvU/USx8
	 1kt6Xb6IOweVqbJSpVI+TBoVaCm6mwJKqmUjdqdsp6HJELFla+0bivMK5q2g/nQ2OdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okNF4HJ7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKXrdq9a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA9C5606A339
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA9C5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=okNF4HJ7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iKXrdq9a
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0B6923039
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=; b=okNF4HJ7gzTlEsxa
	7iZVAD7wV23JyX1PmfHro93Vv4kBf4IjNrhWM1C0jJwL5t/p5l5puRnbTO1Bfz5D
	1ljVZuWHKYEo0ew6hK9pPmw7psyxL1quNmTQtH35H1OF03RH5dOiYybTToMMxa/3
	AEQNEcx6u+dMvIbpSFfrwlDV6ZwJXjYysxNmK/qfZ6OSXeG3XNkleqe8IbjJ11y7
	eK+c4l9IO8GXUkThJxkbwcCQlopuYKkAFrvaovQu8x7pK9SyRaj4n6niXuv0IHT1
	2bZJaOCcyP9mMinPdiyai4ekuGCqx06yZpS/DMs2IORIcU6LhE6Q2zlj1e0NQ4wr
	HcigPQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hu7ve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:52:10 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8eeeab248d0so1078657b3a.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591130; x=1798195930; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=;
        b=iKXrdq9a2yBna4Exs/L4+CyTsbCerw6aCGYOG/T3RC9UjaQPcFMAwBXLVaeFjy4kR/
         90/hUmCFqrgq6AnjtXEtqooL/s5iCpDglyp2ARuWfl5t4wh1dfabs3nKsyInFYuTzw3N
         EGjQ90XhBsE36/o0Il/zzcJ7JHGJ/ZLPNcxcG0v/C+H4J8uBTzkKX+1/l1OrhOlT9xSh
         nC08EeQbRakejyUb8OmQ0JS5bmOA6Edi0IU+/uAQi1vR/5TTyLPPqPW03DiSJ0TMQsBB
         l9wVMXJNCpqr/Y4Fs6Ds1eZK7reUWbOLqmTaoNDZ2V7pRiRAhtmhyS1sqSDjnSS1IFdT
         zPxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591130; x=1798195930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yu5lHLtpb/brt1bFB6CZQ90JZKhSVbJsnm8CN64EC8=;
        b=oeuqHcDaIHYDjeaBvIhuylE4hq2rdahg60A49zy34Xs0nuqdTf/1kq3SuOOHkDnOMW
         X/p1jlFnGP1vqPRjiEcaUBXUvTE6AFyv3wtxYrYTOoDNOTVkWUwwLfkXy+MGbtVwRBLj
         iTx9EDkl1QfMizk7Kr4tggm7B3KzyISNP4DfXgQkTtSwcUXfZPBrEXB2EhsxGXBNp9ve
         JRbrqVnMe3Uzow64Oc9DFMtLyp4m0+pJR41eg8wD3PMAvY7Tzmt3N/YVsarFKBQDMD1n
         Lws/Z3aRIZ659CcJ/lv35X2ni2kaprtlq+qC4+WT4zi77FS8WUik5ZaQVN5kigm0aX7T
         JYnw==
X-Forwarded-Encrypted: i=1; AL+hErFAIobP57Csg1u60yLTSPDtk0TW5pYuqnAd+z+LDV/UDEFMQcN8bj9VnqxoU8Z98Vn9vocjH6Yiggc2@vger.kernel.org
X-Gm-Message-State: AB4q+uGvheYSJnKzIjHH1Ci4YMwkW/79seDHoyq6LcNIseikxDPYnGTC
	bCjjFKWGfw1F6NE+/3wfPr0qZkXMRgMe21HceLrXp+ecIuF/7s/Gkx5Dr3N9uLZMbTvr0TZLs06
	Mem+tLBCrFiheP3WyHyzT2eI4xSW/CrGFNCYtwE5veOQl8KNIMm9aB/LmdvTjgrV3
X-Gm-Gg: AZFdTZdfwV3DMHrrUgqhca56n0fAJUfa9/VMLk8Nq8HjUnSVq4MXyZa8Mmq5UfWkJG/
	s9cXsthEZw9uSGuk8+/n3sEwPVnbke+U/qnQm8Pb7v0uN7YXdeYtPoqsLUpqfEo/sEOcsq2ttfF
	hGSmSRREX/tmyoVEwmR57bdI+41xvziRNMv0Ku2xoC+noOFAjAof9LIYeb2V8wXyeEBnY/hMfsF
	UVxJR/hEDRElWj1OwoUtsjrDcaHUELnOeTQvIbzo98I10ukYEBwk3eVAay8qW9oTPvAH1GkqnPS
	gHSDB7PqbE6ARSy4dzudKv48tsovMd96YjuWJ4E0WSIPMRI/ejfD+CrdxJqGIaRejrb3E1kTR2Y
	JXCnprm4naDq1hZ1EY0jJqAxSGc/lkU5R4/XriOzcycoCsbzteXHJp+2c8LlQZ2NoJmFYUuXEHo
	uFRxpHH11uX1FNYqw=
X-Received: by 2002:a05:6a00:2e90:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f22c03a7f8mr1291948b3a.6.1797591130294;
        Fri, 18 Dec 2026 02:52:10 -0800 (PST)
X-Received: by 2002:a05:6a00:2e90:b0:8f2:2852:75e5 with SMTP id d2e1a72fcca58-8f22c03a7f8mr1291938b3a.6.1797591129846;
        Fri, 18 Dec 2026 02:52:09 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.52.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:09 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:21:19 +0530
Subject: [PATCH 7/8] arm64: dts: qcom: sm8650: Add MMNoC interconnects to
 camcc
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
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-7-b4865dc93199@oss.qualcomm.com>
References: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
In-Reply-To: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b25105a cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=9O5dLvDr5SPVWTjaGSMA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: GFkrnjHfr1Tk57W2SW-oK2p2K0U2s-zt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX4S1XsFpCCBdS
 dCNijZFcMBaKnNuzC0OAG5Kytm2qPkN10VDrOa73uqS65NYRcz/xQm4GNv5Cq5GZLcd7CY8kK2U
 OC3COUMk2fJyqn1XO8zPBcWa0IMl01PQPiunsK4gGJsEcuTSV7tY3CMy2QJjp6edcw7ocUxr56R
 GPmQabjUMtrRSL980WTSUWraBXYbKPLqyddFHtpoHYDEJaWSAHWAoUAZef3Szm77mSwSuRg3HtH
 WVB3jLoQCPWybq/IT0Qwds9W7q2T+NxTLXjYpXa9zoWdlwoNigHzhf8KpLjcOtcA6N+JF8M0X/S
 Gvqppxf7sJ9ZFk7GmX5MBRhmljOaUe1hjqCu2REWjUloxr0TmTo7OLm1jbU9eUnc6Dx/8kNWtVQ
 6lWd7irEpPscjC+7SpTRox8V6rsWhrFlucR5phOphzwEtHamUfoFafvB/PLguuIXAqrj1bWqXJu
 0tVm0260sAip2fTnFVg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX4bhdRjoBESMu
 Ck6ol4zcVp+/ZV0QafqHLHFG/dkVrcnW6RUQIm/0PpZwdxbQtTO9//akyP1YZJlXWxvRBEvIa6N
 aKZKBpc8VXM0amvibP2bYxOYUfI/0cw=
X-Proofpoint-GUID: GFkrnjHfr1Tk57W2SW-oK2p2K0U2s-zt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

Add MMNoC interconnects to the camcc node to vote for MMNoC bandwidth
while the camera titan top GDSC is enabled.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sm8650.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8650.dtsi b/arch/arm64/boot/dts/qcom/sm8650.dtsi
index b886d850dda074d2d66d5100aba31f79b5f7b9c7..d20a04fc1fbae211de551249dcee020bd5b04b2e 100644
--- a/arch/arm64/boot/dts/qcom/sm8650.dtsi
+++ b/arch/arm64/boot/dts/qcom/sm8650.dtsi
@@ -5641,6 +5641,8 @@ camcc: clock-controller@ade0000 {
 				 <&sleep_clk>;
 			power-domains = <&rpmhpd RPMHPD_MMCX>,
 					<&rpmhpd RPMHPD_MXC>;
+			interconnects = <&mmss_noc MASTER_CAMNOC_HF QCOM_ICC_TAG_ALWAYS
+					 &mmss_noc SLAVE_MNOC_HF_MEM_NOC QCOM_ICC_TAG_ALWAYS>;
 			#clock-cells = <1>;
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;

-- 
2.56.1

