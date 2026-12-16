Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407412;
	b=QO5XJOOL6L6are6rAFf+SpHA345/BIHOBWVxD/InSGXWIHxfOrHGeH8eyR248narrlF+
	 NVO1PrsiSlN3QEalzb9pvBpVgl5uGMOnXxn75dtPItf3yakffwe2bOAJYFhEvSCOlQATP
	 da+urPqyLlS9g0VfG5NAEM4I5T5u5rULr+K38tkMfs+GOH2Y4xXuynMP5+9jn4SP+FmyC
	 wCF2IPMJU/mYx0TIpudah/oj01+iCe1ROt/pJZSJQkBHQczcv2GbwmNuYNt9z4ruHxuMG
	 UFj3i+Xqb6Sf9LiYHk4nIHlQNvNI3obxnByGy21I+qdOw0FZ9p0+VirVv32i+eTnUAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407412;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=;
	b=XIxPadLRuQKrUHQL3DYlDWY/UQZ+dGqoJnYv1zpg+C06cPPOPJqEB+1NkFSBE+ABcF4Z
	 A3Kp/8Q+toEGO/UiF46PPGXLYeJcpsxzAUpVT5zhuUyBurWAxDnJRDwOCgxRVGbOh2Wvv
	 uwTHxycsn3ReD0F6TwyfbNK1NXeDcLCI2hRUj/vq6oz2//g4c4Jz6Ds6X0qD588q39A48
	 ipB4xjh3LcFUqFnWTD6LDmwe5O0APYbkGLnCygGVvZ6+Wpk1fUp9bPtQLWgMwbuqUaIpO
	 Of/mN0Jufi7DA0KUOB+WMDc69gIVQvAmeBdZSI6POEravriy4UrEjhjMD4jTf41qSQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+YgShy2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="ee6t/rh/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73060606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73060606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+YgShy2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ee6t/rh/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7Nrxu1573699
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=; b=n+YgShy2lrXLsUkq
	2kyYsz0YOe9k4W4nSPZaM/RudmJ1uteF/VaRyKBax9pCOescEc1VvKilOYX7rOpu
	p8feOh2N+EEueWTKi+YgPVsgntsM5D0grQ4kD8D5l9xvDHUF7fgsyt4JGmE1wlLW
	mTPsO+Kjgh5RZ+UG4nd0/AwSLTJ+JMJeRTgEeewuUnE0TJHeFCvL3LPFKnVy+pbp
	98WdouE910o2qMg7Wb03BfkZU+VvwPZXsurM68ZSLWqD9Ymv4luhW1qBUmClYJOT
	u+K+qnnC7SztFQOWfZZpQWWkSD8jdzzBXFXZC8rqWhAcA8laGwZHUgRX5x7UnAAT
	kYnbtA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8ummm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f01caa8ab9so3072075ad.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407410; x=1798012210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=;
        b=ee6t/rh/swgnv6a2EnZe+gWdXGjIPBYd8vCGouObmSN6P8Vskg+sNMt8AKCE75uAlF
         D0yXYJpDEN4K9co8CaAkkyA2fB9iTHqhjK60bRZJVZ9GpJrGpRFbXrHh2J0EOxKAewXk
         pQXuEYRZrIeKk8Ihbni6SiCWyt8lcS+HeaktkGrUMk5gwW5J3l0jj1X4PKV3YVTbCKOJ
         gZ0By3CRaE3za1CrbWtsA/oRRdLs7qCqzBFQUKJMLNzzJitVOduyQ8uU4CUnxfPbG7Ys
         n1leCK+SB+y3mnBrAVuWZaVzgQXF0hZ72U4JvSaX0lNkQXTxJrHPQYbz6+UuAAeYUkJT
         PaXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407410; x=1798012210;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hs+JjyE7oBgQwOfQN1CnRkzIEbKGP5uvBE0sFXARv40=;
        b=yDvmf94kB4ql5L+euGNFCg9YbANfS7JKY0HgsO7fdgVdqCFWq6zaJHvatKR2Ms++Je
         g4ThGRhFMvLIOQEDSFO7MGa0QzTwnQi6Ev2FIc6zvUlJf2q1XNlIBipa40VTuuDqKCLU
         WcvtZ1NOuHi5qI18nMHyEqmHOpMOpUDLKd3Ql8aqhd+VxFrR8yvaG/yZzGeO4L/UYkfA
         ySI1PQvZ4qmHot1E8Z0QRLxg9Khs72X3UqtV7CH613vsUP8gO2BqI4pQ50vMxtcNcMVn
         peuLbWfOQqLF+2sViOr8ly/nLXqxC8Jo1NtFFf7EqM9oCQz0CFm1VuaT5G6zWoTTQyHu
         +ZhQ==
X-Forwarded-Encrypted: i=1; AL+hErGpb/psCayGx624Qc3M9a7yezzvJjLS5Y0UeXD9YZH/0XHUEwSGjhq1gcSnKoXa/oY7Poa945yFhSBU@vger.kernel.org
X-Gm-Message-State: AB4q+uHtDfQrFFxoQqYColrkjppsd6wDj4P4ub3sDtFxwTnDbB++osbG
	rgd1i7OT36y+8zfdYzdWEFYTCElkCLeElGQzWENft4jU0azlfRwSuueIVn4skpjHkmYGo7fvZNx
	XPpSGBg9pVFsk71WdFOE1FXwebmqmAQ13xPgN5UWKTD1fw0Fb7jeyQYThFMObSyXl
X-Gm-Gg: AZFdTZcoLvwX9MJz9TdsWddrhciEDsWyGtkraHnTfII0r0B86LizzCQNJLEA0WNVzyu
	3PoVsYudiQj3YVMwjF4nx4kjfhb7G7mkEkuLvYjIwcVCrDSmzUUwZZ+s7vYnVb6pbXjzuFYGtPr
	PkrLpPixc7UcqpdUNyQMolWFJcVmKn87tGcuJ4lXE/fyD56zhHzOfexa2126W+wQ58JnOuzxhXI
	nxBPM8F84nnsmbvA3KbWooLTX2oiGbzuGitVTfhsyky3uqS5OwPLhv8rMoxZaR3SmMI8RH5IeYw
	W9yyEvPgUyNMHOKiH39J04KuyxiiUBu5ZcVKTH9B4uRGLSQF99jrHHz7XqlM+OzaHjl+EGkgiUi
	xIhKpzGsmFNAu7FOcPXMTvf/CV05kxTN/a4k5+LlV7B5UD1zoAL90QvNRb10ER4nwVoYD6ycZIQ
	MInUwWcQmeAUhpl0lCLFlJqBXUOengs/HEuTxLb97aSLmgMtIhljpn7SgDpDOwgzxwiT+A+idFk
	Lk1cA==
X-Received: by 2002:a17:90b:1646:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b945e35548mr3344610a91.0.1797407410344;
        Tue, 15 Dec 2026 23:50:10 -0800 (PST)
X-Received: by 2002:a17:90b:1646:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b945e35548mr3344581a91.0.1797407409703;
        Tue, 15 Dec 2026 23:50:09 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:09 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH 2/7] dt-bindings: arm: qcom: Add SA7255P Ride board
Date: Wed, 16 Dec 2026 13:19:49 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-2-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2242b3 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=f00BEeHE8C4t04T4m0UA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: pAJk2K76VANBzCB3X_OcnfQp-hZUKY7B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfXwKsPiq4kz9zs
 ghv5yEgFupcxB1CvUMxl+2hXkdtqyhAN4oZO8AP8/TypylSQ+rOeHHQ/11fw8rwjDeD5kPg42JC
 06l5t8qFKB2AqW+CVNhihy8u5UfZDmI=
X-Proofpoint-ORIG-GUID: pAJk2K76VANBzCB3X_OcnfQp-hZUKY7B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX8I90Dn5Qlb4z
 r5C6ZO6vx8jO8mNzIwd7sW0Q4vyO9B2G52OueK1DGz6DjZ0NJNoe/7+Ry6O7QY5zHTGan+14Paj
 jPgYOyvUHv2Ke17PblEnFwaNFButkkhObPgjMdID/vAvK5LanhIuOMO00J7Ja2PIRFnyTEs0LqD
 qYCFyitmBCSy75N0ndskmJFEjNf0Ux0lOVHvuRm+xTsb0sH5ySUYSGEcicjcIp+l9zKZ5E8XJb2
 YOEhe3p97lDkkq6lmHAdU0fLkzOEP9rZQmdCExiBEhdCARtbXrpheaFVavV8NYCSHUKo8SWeBZU
 +DBhDLoLMz1gLqM31XEHnPqzf+oM4V6zAdzaLAyKwsYrWr2cKdkOzM22GuAW1xKigxUzRqml0ZY
 uMZCIWlCQpXxawk+iakIiA1D5GHOiKsLdtaRmb4I750KGG2cQb1Fjuaklcm0rfYhYsCXcLVk6Fn
 PRf1idTGwMeoUaYhV5Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document the SA7255P Ride board. Like the other Monaco boards, it uses
the qcom,qcs8300 SoC compatible.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb000036..21f34e9d2a03 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -500,6 +500,7 @@ properties:
               - qcom,monaco-ac-evk
               - qcom,monaco-evk
               - qcom,qcs8300-ride
+              - qcom,sa7255p-ride
           - const: qcom,qcs8300
 
       - description: Qualcomm Technologies, Inc. Distributed Unit 1000 platform

-- 
2.34.1

