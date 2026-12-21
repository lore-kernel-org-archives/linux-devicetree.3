Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858637;
	b=2AaoNrMABXvLbiXDQShN2yXyC0gWLPM83ZTpo9t8243GGAXpEtoG6TxNEVEN+ebU1812
	 868nSN/5D0NOfnRD9ZQKNqVLq3ogB24wrJDGrxkfUp251nNvGhCHoVvyfsWIZNNQlc9Ro
	 JV8O3GGWTSnAreNDys5FmAp195nWQvA7lxhH7v7wuANywQe7bG+6F0M/XVYdzYPeX/4Nt
	 DT/yXVjX3+MRPJB8Js8e1OByj+5boesSu5E0ZHLbBTGKvUf+cAmULICnrxghYgeEK3EbE
	 kXz9VdRfMnB9Stvczdw9BJhe/GWKr+9sVDqQxW4PTeBLaSS2r1zfmD7n4wn6ZsmfoRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858637;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
	b=1n22URY9VieYYGj6FlyqjvaYpAPozQ6TOCTWA2Fzf8Mef0I2EBIUViLAehHFnZ35ebd2
	 9S8CChQ9S3+UdtFLbweT6TBqoj5DWEJ1RhDqeYJVqXCuB2d5ZhAgLDxdq1OFMIOicAA1U
	 Bjc9wMiBGYebLhZF+bGCu6thvA8xoq3LVg9eNVcSgbEpnlp5PZzDbmo0dya28rt/174Qj
	 GW+SI8uiC9hMOh7EDnYKGc+/3LjyxgVvUSRLp5QaMLpyUk3YMpuxmCglgOPDCbixFJfBR
	 91R38Fd/92XGFc0Q2u3sw4NLE2LI6Ge97qDyQ06cvo5nHzaKEb7kkVKG0cW5R1+0Tow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nahoYlbl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJfWx8k9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D94D606A338
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D94D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nahoYlbl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BJfWx8k9
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVCc61886795
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:10:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SYepDQ3KlM9
	0v2o77BHakUqcyvPzmBnXpM0qWZasThg=; b=nahoYlblg3YtP00HNYg9jmHoktG
	NCMfQy9hq/Wrytdp5CIxPW7rfkze8ilaowvEaj3X9ffA3ZIZGIaL/8OBbUk6WZHW
	8d2lXoKELnLsHIem/batvY/QoXCnqgxr6Wl33Um+4pSeEdJbgksEZxFqvqq4O3R9
	Mv1UhgV5qgyUNklsQbu7QHVXRi0yxhrfoDoEWM3hoUDGGuzsDTmlPoNZEZX3ZH/h
	A02DzueXN7SqTAHCCTZjsZKL9TLBH1StaJ10sqxxi58WHFeBXQFjjJJTRr+rm4cY
	KmBK25v1fWgBfrp7OkyScppMMf57VWjrrqN/z+gC0tA76JrbqjJcIFeonDw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgs4t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:10:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso2440455eec.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797858635; x=1798463435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=BJfWx8k9DWFJC2kxsi6WZDiOx+hJ88bSkrJBv909x1nBll+cq0KPAcG/bX8ibR8G4d
         f6sdcZuQzhCWusxpd8HFW6zBj1D/VXL9xCMIEn5xVpYv6HQodMlK0ebafSSn0O9fCHII
         OTdKGiQHpSHtPCkFR4Daf3C9DGJ/PK0Z5kFPTSyNuLhU2HhnQpnKRIoAfL2z4WTDoeVh
         HM7aqmha9lNSjRD1QTszpWMj8rmkFFmy/5Hp6t6ZgsWM+2kc8gHfTbwvZyj5sPBPgLIh
         ULlR9cAysaW6m3czSmXgJQEevqFA9MyjYQZWzBfT+Yz9/Yx/6Vuagd8ZscSifkxJlqDS
         fLOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858635; x=1798463435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SYepDQ3KlM90v2o77BHakUqcyvPzmBnXpM0qWZasThg=;
        b=G5WMsNgF76ncxUats1vOdqrO19smTFE6Vu5DfnHHGh5F+yOAt8PKeSwcIXXq5SdEBn
         YTF7tkKPi4d3AKZ9QsjPbhu6kK6Q+URf0B9ONk6GG8wd7JQIq7aln6XU3h0GUUAuR6Um
         0XE0juAXFz5C1kAgsDICLCn7HXiz3naXt8Bq/fxnYk4fXPUbq5kEXK9UQmmyD/oL5+xV
         bEHjdm/9tC5wVuAhkWuqBEOO6hygT9CygJoQa73oFqh+UQSRNxLh4ex6RTlZgUnbegez
         Ny7i/+xsgw2kQGqUqCLpN/rinbabgL4V1Hj9t7XCqJZK1tlJd6bFq3KASkVTxK35y100
         d0vw==
X-Forwarded-Encrypted: i=1; AL+hErF2LqOdg9g89MICtwa4emX7eHLyjlgffOxk1DjCe9GEjMlYMzHebGaa/GmVXf97m3InO7Jrb28nBDbr@vger.kernel.org
X-Gm-Message-State: AB4q+uET8QkaWVCEVVEcm/Ab3vpcw8wKhNHgvjnehujz38ZrenVCIHII
	RT1ys4v4NVjnUizsKgmgwPAixI0z3F9LFMzysO7pHPk5Y4ohTztN76jxOmR/Qx4iiHdWu9VLoDa
	AOKDSwNkHF/uJMcDTenculJ2JtKTg5W6irWEfOr4SgjbxgYYVQUXYFNzyGcnaLQCw
X-Gm-Gg: AZFdTZdSFJ3lcbF/8GK2N1DesyjjMCU3eGo9e72ykm5Zp2ItxByx9w3Ai3cw6PGNunC
	KEkQOAMCF3kf2ctvMNBDWFrT3McRENh8/iYVekWI0sdrcSFQKORLIpe4QqZE38mxy7cE8QoPC+/
	BEb/+gm7624VYsay3kOdKvsEGW2ztkNE+2pO0T+mfh9XNDSYgHfsd7NjLYSiUugnjFGRb1yLmDT
	QxsPJpj+b+su2md1S5+4bVKc9934IZ2aRJ0qY3pwmed2g9L80IsrZ+OGr/1G4cOnKR8SINIa/CH
	uPL7+KgoZOPeg9vqaUw+zDZk5UuCPQ2r39LugM4sUIxM5yhOmLsIJkSvInm3QkQvzAYg15UOLSR
	O7UEbDCURHnZUpXSmklqv+SuTzdLxFt9roZUdIaVI0ghBpa7pyEDY7XQ5+BjgtkvnA4DvpQH78/
	tXrh+zcEhgbRizqsr9sQEsIp87VQ3jZ9xNKBDEIlBTZC4=
X-Received: by 2002:a05:7301:6506:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a9cfe8bf8mr9240737eec.10.1797858635464;
        Mon, 21 Dec 2026 05:10:35 -0800 (PST)
X-Received: by 2002:a05:7301:6506:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38a9cfe8bf8mr9240671eec.10.1797858634790;
        Mon, 21 Dec 2026 05:10:34 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ad0c3f7e7sm1301970eec.15.2026.12.21.05.10.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:10:34 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH RFC v3 3/3] arm64: dts: qcom: nord-ride-embedded: Enable ADSP1/2 remoteproc
Date: Mon, 21 Dec 2026 21:10:07 +0800
Message-ID: <20261221131007.639348-4-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
References: <20261221131007.639348-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b29254c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=f1cM6hnKwqX_T7CTJdoA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: xBl8M95TZMepG8fxLQNCAatK99fWv-Hl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX23h5mMEngnpX
 hN6RGZOZ7nGSca5O2iA7cR1ICbdPfMrBN2qaqH/SyelWjLrr/MRLMjzceZVIq2VQRa+UcV8rgMr
 ldqDJKi822cQucnCwf1lCzjTAerkWfVaFlWfFYb4ErV5M8jgYfQy4rWBYp3i/D+60jJQpVo/vSI
 uHbZYyRVW0PG89W8oTwvzHKJrOmf5WJl+Fg+Ggf73Be4HbFQR8ltzCmwhgiJtIWCAome10OZLeK
 wipUEw/XvBkbH6cz0pJnApJvb4w9bm5Cg9uuPftrd2z2XOhc4Zu3gReaSWoWaDHSnOYDpOj/zBA
 S9thd82EDUAasOWQtcer51+dPAq6H3FTn1qlm0BQhOi4g04/KtoA2aA9QhOwXxy+Rqg+7neoJDm
 ZV913Aqf0zWfbCtprE2ToeFF3C150sy4s3itHGtT+Q+cbt90L6AnaCCTGKpvLfr/1WODZuVjLwc
 ZFxpB8UZEPCmIgkq+mg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX8lehopKmu2jt
 N4875nIeEJxDfLMwazSQAhQs8Mv80leIjpvUQMCCTNAN48/rpYiH7duvfurfIEB03B5oQOUSXHM
 7xLYDI1OWWJP6m4q8kQHtZgi5FflZaU=
X-Proofpoint-GUID: xBl8M95TZMepG8fxLQNCAatK99fWv-Hl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

Enable ADSP1 and ADSP2 remoteproc on the Nord Ride Embedded board.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
index cc1c39a1680a..602d0197fa3b 100644
--- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
+++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
@@ -803,6 +803,20 @@ &remoteproc_adsp {
 	status = "okay";
 };
 
+&remoteproc_adsp1 {
+	firmware-name = "qcom/nord/adsp1.mbn",
+			"qcom/nord/adsp1_dtb.mbn";
+
+	status = "okay";
+};
+
+&remoteproc_adsp2 {
+	firmware-name = "qcom/nord/adsp2.mbn",
+			"qcom/nord/adsp2_dtb.mbn";
+
+	status = "okay";
+};
+
 &remoteproc_cdsp0 {
 	firmware-name = "qcom/nord/cdsp.mbn",
 			"qcom/nord/cdsp_dtb.mbn";
-- 
2.43.0

