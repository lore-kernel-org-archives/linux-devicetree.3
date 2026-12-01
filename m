Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108529;
	b=vIYOLWM+hKRKZXz9pM+sqgEtnGClBjFKse8LdozyAMcqwZM/ilNUfy7aqr9k5Af71G4y
	 kGuJabCVlnBqYUrV4FVxFEMBjXOn1jf17QXU3ssGhcH1Wym9dg8kq/YDOQ4zQN4WYJ4hu
	 7jrOVQ+s9WoOrttdhOEnRvYJuvbBi5lhcOJw7c/6If5A4XcgiXBEOoXxrPmBbqj+xxd44
	 yT5CxCzyXKVCd5SihTY9r+tDmLrfM56qIyletusvyBDeTZXz9ZK5zeNnBPbr7wKN1nYBH
	 hSTl21+J0rZpo/DL2Q0eV3RkyGMB1H5PXWZ25vGJG8cKVjjUz9dKMP8ePNBvu8oUEwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
	b=mZL0zrmHDm5SqEX5qjU3Byfn1TwOvvlN0v3jJFByhzGfTkmAaXMbviicaN4QsgYn4ZTl
	 6CiZdUmzKjMcemOMt26p61bTzWkwFrRINoH+3C/yB0MwVeq4eIaaUV9QcHSMmyaZ+Vtvl
	 XX5ZKx7KrFC8YKp8v8ykN/YBpXmzVD9BmeISDpOIm4/S6rXhFksVzFRK2Jm5cCvr8MDqp
	 CQIxh/1nF2k6zS5oUGcZI9wXMeDkyiKmTc5xomptK9BURXAwKz2xxa2Et9faD4nLl44/z
	 I/PqOMxr4izCVTNDSn5UkqvVrLztaBgTexx+HzixwT3HkYO28SLziietM7oy49zUs8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiJDfrUj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="h7/1P48l";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F1AA606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 07:02:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F1AA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BiJDfrUj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h7/1P48l
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B16mla2469224
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 07:02:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=E5Dq0m8vUJj
	sEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=; b=BiJDfrUjQOXsr6iuguZU0tr3fMq
	KaNI7qMpE7le4ogsdleN3P5M47oEJv5cMZ9zJyiIGyoFMWIxc9n5q7foDqS4T00/
	jbXKrygjW2LtJOVsN5FaqAsbbdHN8JYIIZ3E+GLT/4BwIoy7t9u6CVmyP87M4XOB
	PVBBfmG5RuV62JryOkDhVoxBsvuu6Kq0MOGaaFrF/9sWoLqVLYU7m6Lg1F3ZPpbv
	dk5zNx755S1SLSAccMRqYMJXMgz/zujpm4FeGUaVOpcVNSaBX2MW3VXnHExk1bkG
	p8czL/sURWzeFndJTS4rvWskiNEXsfcIWI/WbrERh488EjpUUy0UFX58b6A==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sa201y0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 07:02:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04580de55so66023925ad.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 23:02:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108527; x=1796713327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
        b=h7/1P48lqoVXsEhg/yvgyfriM4vUbSKYblT7M7EGNtgfxew3maWjuUw0f3syed90m3
         /VgFy7aWzA/sU6ogcjYOPuTyoygsj98bm/RmZJ1ngUH4aDsv4ryO51f8RgVq/32zfJlT
         gIAY1GdRfrd2kcxMMvZKyT0HoiWUgcFZ4g4MHVpIazNYjCC3TwcvGM/uzlrX2yWfOS+R
         pRp4MxALu3ltVTQwxubjml+10ByCl+WFGjytJoYxlua4DgcLeqP3r2tqwqF0MQDcIVDd
         wIYcTLUQX+dsYzGZLCDL9e/Dz3fqC9VYnefJiorls74WRstyBssL+M64X1U4rvaIVK2F
         32ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108527; x=1796713327;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5Dq0m8vUJjsEAfqs3bdZQAq+HtSD1tqhYPT6kAEwZc=;
        b=1Qfda26pIJEKbrTfla/M5g823xJl2Kq62rNdgTlfuP+QwYRzQA75jZgbwx2G6zNOIj
         cwRJfCb+YCP4CzDC9xq0cFZ9zJRjizgS0pAUFRUgG3IfqCyynpazPC/mIbLTo8mxtTDI
         gVvFbIvOYTDcviZgnTYTazV6yyeZVU1c8hKcErUD3oEdE7yfPqcG4Vm7cXRL+hzs43gk
         WBKXT5NbTmumzHStIZDrQGqdGGZHef0BzBpwrTWPbQgg1CmVciK+xGadMit870MgM4L/
         M4WcATVO4OlTcE7zyzjaotyl+TNdipY0T99wcOc5BCtjZ5Xnh3DT67dmhxrwuu5gv1cd
         OcYQ==
X-Forwarded-Encrypted: i=1; AL+hErFjRF3vdSTmYW+aJDWkKAtzdbfHYMcy2KGzxixtH9mp5FdPu+ru9EQMbbQ92kn6Rb1pYz3CZ3uWY4D5@vger.kernel.org
X-Gm-Message-State: APuU4Z/vAJtU7FWPoGZ3HW8IxDcnTbkNqHML3sMV17KOVK7Do2N1xFdd
	QDLHsbBCwNaa7H0rIX+xdD6K0QnokG0hBrtP3kw1fJLpkGMjdAUOgbZhvvPm25pv2NW8Fv285CC
	nKlziCHSFoDE70JFsl1hZ5ZaZfgyoK49UibHFQj2HrERB4CUbl7Re3IDfWink+HkL
X-Gm-Gg: AZFdTZfLdR8EPzfztRR4JaSg/pPnk4tw1q/lNJNsw/fq5PcPkmZAQ+Yr024ia3OF4B2
	YefF6MwPdjCZRp5ct7cGHoYlWTK2yRfr1InD5WEQ1ISHybA9H1aEXOPYU8sbdgZLWXtdQYGFdz7
	6wC0+s6le2Sk5KkuaGyBdn2hOcLZtF0mlwh6VMiEYss8WO6wmlkea3jEPexOpm+NKUsS8A0qg4q
	hpGU898xY2Z+vKzcbO1XiWXhYtKCIa9PYzBOUDhPgdpruQz4cHBoLvWMjmrQok3ww79+nLDusc6
	69xETKV/WGxQgEAGw3bkv83uEnjKkEJZL3g6yFROgKp9ayNy/Ra+OUKtxGB7n9t3LqLevRicgK8
	N1F9vC3ylK+xh8cDZ2XsceySP2ICqMPxSWj6uNUmlg4oBMGUCRNu49a1hAsFwGz1LVanDnoal/9
	B6h/ROAeSM/pYo73YjemejP2tdUPj+lEw4
X-Received: by 2002:a17:902:eccf:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f03f176abamr392535395ad.19.1796108526525;
        Mon, 30 Nov 2026 23:02:06 -0800 (PST)
X-Received: by 2002:a17:902:eccf:b0:2f0:25ea:8fa8 with SMTP id d9443c01a7336-2f03f176abamr392534945ad.19.1796108526040;
        Mon, 30 Nov 2026 23:02:06 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:05 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 1/8] dt-bindings: remoteproc: qcom,nord-pas: Add ADSP1/2 compatibles
Date: Tue,  1 Dec 2026 15:01:30 +0800
Message-ID: <20261201070137.360878-2-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=A8/5rKWG c=1 sm=1 tr=0 ts=6b0e70ef cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=e4ycz99Eomn38hpfaZIA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: 8H7O3FzClCjmaRwrnze89ZqV8XBfbLev
X-Proofpoint-ORIG-GUID: 8H7O3FzClCjmaRwrnze89ZqV8XBfbLev
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX+1yvfW4i2hq1
 xIAIADvEekH6uJJNEKY64YNQjkzttbaoAt99r4mAi+XqZM0kpWzzOY/kG8LRq9qGJdE/0jT6HCW
 oER/AeTigeu+IbfoJ5GHl0gBZew5FQk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNiBTYWx0ZWRfX2gqpCFWXGevQ
 T5VfyJnFnNwarPrax7usMQ2HH5Lqw7k7ZtBLvzkRSMs2ELI5FK4kS18ZxFLojpGJutedL4HX+o/
 6R/7RvO0RSMoUUX0op670Qf8T/2s5kIWHrSpD1xM0A7vuFL1ZqC1q2mEK3XhyNMLEFB0g8Zucgs
 YSt6x79DiRpBxMVbH+inzVEmJiQfphJNUeoXP1X5ZMTU+sAOIcoe1eRm3vK6I10ekC8sdMPplab
 z4+/d6/cMTq0gEFI+owbV30qiDcuXdAHeWEcFXuyFZWTh3vbrKt3XiuUPjVUuZdbftyLI2RJrkn
 y6EOGru3G2QWqoYk0X8hL0jwnUJQPDlUfuI+m4bKCh0QEq1u1k/mam/0UYpIwHWse1kX+CrXyq8
 nSJjxVWFpKNMnEaKDbovTA3NLXj7xVaN9Q//4d8eFVq5Z/PcXiVwqVh9eYhekRnqOD8QOL/WZK8
 CB7UayVrD74SQ+cmmAw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 spamscore=0
 malwarescore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010026

Nord's HPASS audio subsystem has three QDSP6 instances, ADSP0/1/2, each
with its own independent QDSP6SS block and its own Peripheral
Authentication Service image. Add the compatible strings for the two
that are not yet described.

The instances are not interchangeable: the shared HPASS resources
(CRM_COMMON clock/reset and the AG_NOC bridge) are owned by ADSP0, which
initializes them before ADSP1/ADSP2 can boot. That asymmetry is inherent
to each instance rather than to the board, so it is expressed by the
compatible alone and needs no additional property.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 .../devicetree/bindings/remoteproc/qcom,nord-pas.yaml         | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
index e90d2953ba69..ca473e68a3ab 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,nord-pas.yaml
@@ -17,6 +17,8 @@ properties:
   compatible:
     enum:
       - qcom,nord-adsp-pas
+      - qcom,nord-adsp1-pas
+      - qcom,nord-adsp2-pas
       - qcom,nord-cdsp0-pas
       - qcom,nord-cdsp1-pas
       - qcom,nord-cdsp2-pas
@@ -101,6 +103,8 @@ allOf:
         compatible:
           enum:
             - qcom,nord-adsp-pas
+            - qcom,nord-adsp1-pas
+            - qcom,nord-adsp2-pas
     then:
       properties:
         power-domains:
-- 
2.43.0

