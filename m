Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797479801;
	b=OvycLkxnHt9eQ0PI7clFZSUVdWLN1kPGisY8SINqN5+3JK7m2eGvgz7h9uMxMHcUXkuf
	 wz0Sd5djI6WItzJ0EGkNOiXRABdPZ8ZAmJ8UvcD2DRwvqcwMC+I7ZK72tnNixG9vP7qBq
	 WE0bReBg2yGPi0qGngAodVE2ZHo1UCjYvHBWyBaG9sojIggLHMfeehpmM9bf1GcUQy2/A
	 o2hkhtQ/EL8vmbfyzahQCBnm2wg5FT/OXM/2qmJ+fvjy3GIFVRGVYQLtpOMn9HCQbkTOw
	 FbGSHPrtNxz1lMbiez8G/sBj1uZl7urbFuSs5cd4E4VLdVyDy5Rg0JgJbiQm1E+nsrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797479801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
	b=xNdn6qKXCqkqkjb73wu2PRpoOeBgmigaqUCcaecmdUT09FkexaBpnxI26WSBaL8LqrJB
	 v4KgOlAzkCh3mB3Yun3m+qKRx49+lAyENJ9TTkNckIZXrhgHDAM0KifCKVygVtdrYbLF/
	 nFru6DODpffje4O/k06bg1BkT3wHXHFQKdPiSWdTpelnV3txQf+CUrR19QwbmZWnF06nv
	 nou5pYGiIxAKKX2yaDcg3nRyG82l8xPvf6X/rhqjkaY8F3kiOq6e5XXHtYyMo9jcfokcw
	 L4ylQPcWiPqBhK7uHA1hCxGbAtQQGC3TP7ffil1dJu4pb/F3BOLZXcG34XXExaHN2WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=StGZwY9J;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlfJcfoI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E42606A326
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83E42606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=StGZwY9J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UlfJcfoI
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bMQd1451928
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=; b=StGZwY9JFoQyUuFm
	5hM+eeUIB7efSXnUntbbA0s12fSw5l0duR0ei6Ka0tMKD4aEZ+A/5UbTUsTUZcLR
	hkyncacnZfGw5hJPPoSK1H5PLVs9TgmOWj1GtCNiP6Ae4Nn8EwvM8upkupa4sQ3O
	8ui32mJd+VTVUEB8YJLWYoCkwis1cM9K2PgGQNWhQOxbJBRu9i8zAsmZeEIdRf3D
	Zpn5AGZdIF2yVuZtpXkcuMPuiEYR2if/A/lV3BtG8U0pNAXxUC4HzWd0Vkjvy+OG
	ak6MFIMRn9hiCgAZMeIan2m8Gh2jx9EXh+zk/KIZcWzi4JjB95stCPTafUlc3W7V
	un1Grg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbj9wf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 03:56:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso290966a91.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797479798; x=1798084598; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
        b=UlfJcfoItxLOCLnOa9qWkbwd8t5kTtBLnguR4ksHm0PJWhjtv2NYgMuNt5rtthgfU3
         1daKWc63UMNGSaiJ+DWwQ30/h21ue/Cv6WoTu4t/uIKt97+O3i+ECOz/jrJ1gLvvnECF
         y5L6KAPsiNev9A45degFqqnRkt9ar79tqX3LhGclQMStBLCf0GBJ67+EN/mu/uJWRGGE
         tTA1e+LeHLtLOff499Bc56j42Jgi/vK7fWRS4Gv3eLXjAyanhpn1jjQAFQz4dq/c8T0L
         0mCkldC4EBGyLZtbwqMGjWjNUO6UqGTEjst7bXxCzZol++v9A/L05o8lBGnY6AOAIoTD
         RaMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797479798; x=1798084598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uykHRqDHee5fPml1KfrnYwjbxCTPClUauiQd4p08mw8=;
        b=LdFeLawi0SYLT3k5zWPuYE9sqqLPNTEfxgKoTMQ4o0FILwBLt5aCkW/x5pQkL8Jdb0
         MBRV6X8ZPwRh4AyiGhRywzJ+u6pQwa+JU7hf/wiulNyPCzmqtIwYVDxsl5K4BPNYlBrw
         ricirw91ytUCxG/+4grDrl797obBqhoIOgBSfGTkQGPqug+njya40b+BDJJ2sc3f5RqO
         8+ZPyPsb6BDs0iHOiYafwQ39xCZhznxXPFQFAbSrPUs9In/RQt8ajMxlJo8oQFI68Ava
         5qqp6YUO7KOESMm+EPqAbE0ZAe4sbMiTvNSmMsB+WwODZpoowGnQilWQ7Kcnv4j29MYA
         DzJA==
X-Forwarded-Encrypted: i=1; AL+hErGv9HwdSb9mY0+Epq/8uXaQqgrFz37+fqbiphpAdp82iROXCqyTDWJqAGbgOguJm9mBs1h/XhLRzYM0@vger.kernel.org
X-Gm-Message-State: AB4q+uGl2HYtwzfs7uCV2e/Qx0kmkppQrVoNZpmoTch0qYsrLkhMCKQr
	rlgLkeyuD5z8Kij3h9ybb0uB7lqONlQFLs7ugjdJa5G4tgzLOSYpdRF/uq+SYd0i9dpcrjH6J9G
	SUAJmy51pyU4saR+aVGIVMMXt55dhnvlIjvVf8rNc4RKt3RWDQESOyZ24VVe1uFAD
X-Gm-Gg: AZFdTZe9STpCsruMvE6InvwtRjB1QqQO335apMicB/D2WqqMqIvuSC9W8IUVnyzA6wn
	WewESeV0O6dmIRZg/o010TNeVTRtRCdiUA2RzM+IS5rwPOcleP0XAzfZZCTWKzwUIssHXn3yvnQ
	CRVlw1Kzvgm42kj4FkYWguV3935k9O+lvebKefY5l91sdSFzDjjMFE375p3vgjmiC5bp2JOE1Hw
	BBc/cOTikuMdqrj02hoviDXgiQEd2Quplv3ivJ7//6craKOOhRFAA+Wjqto/DISS/WQUADyu5Xe
	IhnNUyMRxXvjiDzB5QNv8jMsD6ZCRePcuaeGbHEPGojRHGQQUSgNxEwYQwn2CpYiXrY4MLd6DvG
	SizMZYWnpMGY5KLr2hup2AxTrH2l/jMVbrHgrMPWnzA06ygL6WLlwPmm7GXSGBz9s5Ef/HS2N1F
	05MritbPWA
X-Received: by 2002:a17:90b:1b0e:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b97021653dmr353249a91.67.1797479798397;
        Wed, 16 Dec 2026 19:56:38 -0800 (PST)
X-Received: by 2002:a17:90b:1b0e:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3b97021653dmr353224a91.67.1797479797917;
        Wed, 16 Dec 2026 19:56:37 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm6852982b3a.38.2026.12.16.19.56.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:56:37 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 09:26:05 +0530
Subject: [PATCH 03/12] dt-bindings: clock: qcom: Add Seca display clock
 controllers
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
Message-Id: <20261217-seca_clocks-v1-3-9ecfc2684fc9@oss.qualcomm.com>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
In-Reply-To: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-GUID: 8YO00pstEZ_eRod-koBCtajHgty1qDwJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfX9JsEyy5jm0p7
 mvRRfQcPCv+cg6xBarYperi2gjGecHn0m1xNbafMEgVDAhD5CF3LU6yNdBlOHuErjJGrfTC3V8f
 T8i91bOl2XXy03Xv5UAYApnkGvvuVjk=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b235d77 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=cCJowmsVNp1gUWugTFIA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 8YO00pstEZ_eRod-koBCtajHgty1qDwJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxNSBTYWx0ZWRfXycgXfb76aSfA
 no+APE9gQUWrIJ0VI+A/SxN4/rk97vMICapmEmQe4b3MrDEz0hyBhSF89RT19xVF+22oCI73V2s
 nQJNcq3B+3EIuMJDUpq3xqICfjBvPg7eDmlLt9g+Oj+NG5YkYu9vd52FfHP2EESdwKwhVQQ7piF
 WYIIFvD9DBHsKrXmqhjIqHr/atYRqThlfs6RCpUxwwsK+MYYxqykP5DuiFVcbcozUXedPFDtiVX
 SR0uwHfqn+JjIsux+v2MXTqWdFM5S6ET2xGQA1KKOuzq1TZNaIil+HGuG/KPhVS937D20m2j3BJ
 j4TsO7Ig9RIzwDWlhIli2fRQxXODSXNUDFlOrYnFDtVwAtb/lujd6QpiMQjKzZ17ReI7GodZzUZ
 PAdlY2JJfHyg8cJDSkEZCzGusTdjgtPJGmhSKs6d3+i738vrqgholdtdX5pA53OJ36DqSeepoZE
 QIsjTA2aGKX+IfuKgOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170015

The Seca display clock controllers are identical in register layout and
clock topology to the two display clock controllers already documented for
Qualcomm Nord. Add the two Seca compatibles so the same binding and
clock-ID header describe both the Nord and Seca display clock
controllers.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
index 61f58fbd5bd21c7f36081e7ae066176fd19a5811..b9a3514bc599fcce6d764ad80598d2baa95cf5f2 100644
--- a/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,sm8550-dispcc.yaml
@@ -29,6 +29,8 @@ properties:
       - qcom,nord-dispcc0
       - qcom,nord-dispcc1
       - qcom,sar2130p-dispcc
+      - qcom,seca-dispcc0
+      - qcom,seca-dispcc1
       - qcom,sm8550-dispcc
       - qcom,sm8650-dispcc
       - qcom,sm8750-dispcc

-- 
2.34.1

