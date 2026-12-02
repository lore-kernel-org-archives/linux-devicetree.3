Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213739;
	b=I7VFqgUvPBNmyhu3nkMDmmJJOLa+iuyxtb+n7J6rRatLoK778sS2caJTT098oxegALfd
	 ILHgJZrGCiefuwrXRzlzToZ1RindaccrWVi0FHH+tRfoK6exlbQ2b8FW5SRVKwh2fBLq8
	 6UwL67DtFKC7gLrhywaQCARpJhlW2BADjIb09lVn5tUh1GhND/QhWMxahzuxvWgPt+Fyv
	 JJx4cScOB2OeyXpHu8JzEANJAPe2gVXFdQSZPoANNtQcsAzHiNz/0zMr2/FqPM7yP8ZOC
	 xNy4HqHxmEarHxYuynJttzDLAqJ5lu31xchLrYSiyymddT327Pa170BgPaibVVsLIHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213739;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI8XJ5VIEY=;
	b=WN/OEIHENN5billV8AjvVYEuNY2Cm94YuULPVaGcgllF8X/+6+/BHwMyDjKHvXEf4Lij
	 W33Vo6oqxY/zT7nvyIScnRRR7wkU5BBgze20gnjoTm3No1zcO4fuFt7rBj++YY7r9du93
	 /vGBVjQ3Qy/vC+3bgCjOqtkprpA7l1RE8zV9t8a2HQvVDP91sC1UsYoAMIISqYFPX2dRh
	 NegNUdGrOJU67TiZDmPqG9+Bic6fExjfMj9hvdbVvPw+KbJ1/ol8vbQny57VfWO2IAeex
	 9gA4x/rnXxxwuKW7YFSNJWfM+9csbd5RDH1hX9Sxy+9pFmcvaol5njQr6vtO/vJ7izw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OHaXaymg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ScLUW2CD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEE10606A337
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 12:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEE10606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OHaXaymg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ScLUW2CD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2CAcq6361229
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 12:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI
	8XJ5VIEY=; b=OHaXaymgtlRTAwB++r5VSHKVS6CNgGSFxoffR50NTkScuMHjdkw
	OkdptkMzmuNaoV4Zd3qm+WhoVerlP5lubb5bXLtHxVz2YViBTrQW+aB58Px3REaC
	+c9QolpLAcKP0g7g08RWuXi90W3+vesERQbSXtVk0So8Q/QsU60T49Yn2ngJra82
	4E1lSWD+UEcGGjfwKpPkRzwjox0N4zGhSY3Xn5USuCXkpCojks4mD6Sj5E6OKOFJ
	/AlDhWkQIe1DEG+wxSxSBnJhng2UdsqO4MOPxCw4ZezsTHpanI4Ybh1SyQccNDmA
	X4uPZZT9buVdsK3CW/3CTmC39fmAQVo/gVA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jak3y00n0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 12:15:37 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so12782539a12.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 04:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213737; x=1796818537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI8XJ5VIEY=;
        b=ScLUW2CDe32fxTnS9MuDd0mxYNo5xYHy+X1lEBhDmeIVvAXo7Afr2Hm5fSfjIxJog4
         aMmvtO5ppOjQBDf6u2jV4fzIDq6ttnvB3Ied3Zi08r8hBh+4DcPuypgN7OtOVnULQH0J
         DcSENfp+1w+5RtkYSq4t6NEH7Y/nERreO5JhOPmmBuJB+Q8tJ4ox5vefQ/QmEm18dV13
         vRWIyBzwOzaMrXBC0tScFsp6sWrCu5DuY+LUxYQL2m0bsY08HuaqW+TEpv4qigOqKfaY
         rGWMxcKl+Zpt3emTJ5PVnrnOKsmzrm7S73BdxiTIS8P19dod0V75pMeDdarHVBrF13NQ
         rCIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213737; x=1796818537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X75X6+GnoRXloQSgAh3VpoliR7vuOln3hQI8XJ5VIEY=;
        b=YnA3/S99ck3AhxnbPIFeJ1QGgYWGoCT9QkG18KB8J64AjW5Ge41fHC8kfkhmVOb75L
         LQlkQy9M3CmeTchfCenJuOAZOFaHMLeayoMR+cxJfYNa5zWIGulapRBfF8M5nmdJx3J6
         waZKJSHUDWL5pDwen0bToQkcCPzQm9hHl+xvKRs1eH3+LBVrDwImpe15Sq2T+eSqY/KT
         DEW4zGkGUClYslTbil8vAVcWrU3gVqo4xvlbWCilOtqFhPV9oNO58rkHFcWdkMgkCwQX
         MjCzrdvJgJxZhR+QRi7l8fppZci1F46UC7Rqji4Yjd9G1C46ZWBzXgbrCVcmxPQ+NgRJ
         TV/w==
X-Forwarded-Encrypted: i=1; AL+hErGM8gzgk5yEFZArjYI/98O+qoMsV/yR1yhnItd1XPwsZAPIhe+FYye2yvxdBWd+c2hzbjCGHR6FhiTk@vger.kernel.org
X-Gm-Message-State: APuU4Z8EbavsA5WNwXV0wXLzRtnxnDHs0CiiMjnMvZlplwIj11Xa81xm
	yI/vTG+M8yKzXLEKXjS64jvMH5Y4CpZ6HfVWER2Cw3ikZQnAY3/c/LHLia8g/YwMk5v6XOdcqtn
	+A3L5kZOVS+rPV1M3f4maZpbGEQifFe1oMs6o3HIlCnY6HjGArYlInX/6GiEmz3zg
X-Gm-Gg: AZFdTZfGJqJvlvp5LnjF6qBSwyCejlLpvsfFh771n7XcE58HJ5/FchtLlV9nOuCnaj6
	7S4sXZDY97GRTc7XhZrfLlMgrMFo6x5Rxmp6qM0ejKmB0MXgBpnHysOltEJ16CH3CbBxQQPel2p
	itlIBRaNKkxTKXdw/cTdV/MyY8TxYKRlPf1WdrYXZeYOMOQmy/uWhFNd1AzWFOUYQ0sTB7nPfO5
	t5FY+sAZLPAVyzhD3CaMHuX9Yox5polcugB14mGgxrLOturvEKn1j5c6eRHuyGHQ5S/9V8GzNRh
	BCitBEZGX7Sj56x3fzfsXcO3ef2djDULFUK2HUCwgMVjYsg0GKlJMrktXG0kBPZm/jCKWX474Yy
	37O/tPCqbdhEXQGsKNB+N/Hak1W6XB5tu5GcP+n/SA2CJDJBE1IDszl5a6ibrQQE52hbtGOpkXa
	6I/ZVFMv6wwqqNtx4tjp6SwfTnDiPsyis5odZ6fD74iL+A/T8nsPxzvpC+
X-Received: by 2002:a05:6a20:431a:b0:3fa:6e4a:a311 with SMTP id adf61e73a8af0-4014d456c75mr46104184637.52.1796213736677;
        Wed, 02 Dec 2026 04:15:36 -0800 (PST)
X-Received: by 2002:a05:6a20:431a:b0:3fa:6e4a:a311 with SMTP id adf61e73a8af0-4014d456c75mr46104155637.52.1796213736254;
        Wed, 02 Dec 2026 04:15:36 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfc613csm21759624a12.5.2026.12.02.04.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: thermal: qcom-tsens: Document the Seca Temperature Sensor
Date: Wed,  2 Dec 2026 17:45:29 +0530
Message-ID: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Proofpoint-ORIG-GUID: m2GI1DckFwknMO880d7-X8n54nZGHc_C
X-Authority-Analysis: v=2.4 cv=NPdAaE6g c=1 sm=1 tr=0 ts=6b100be9 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXyL0zVrBnNUa7
 nVWNVHL6YFwqP2OTHnrnDGC6Mp9w+WfHm9ao/x3+LXFSebvMXoJVQ2qsZEW1uH8LmVDhnJ/ntzk
 OX3P2GSeDk4TMJJADv12bdhV7RrJ6vS6XYET42lgt+1C6Yif/VaNiO1dEH6M8hZuGSOfz+NX5Xf
 YTTL1Nk6/x/Ev1HXYhDN+10DJaB/Xv/n2mdLWyGCqHLBdP1kpHPfAfoONyMZi0OuTxVd/O0uEkg
 OR+RS0+Ck1vP3w8wtAy360ZyTB/pVBih4+1eE9/2LlN+HTuIKaRiO3F3ncCackb2bJPhrY/c2+I
 DTm4H3Wjb+qshnIzCwUdddcTiwg463ctw33yxUk5YVHGP9Aa6JNOMkg+pAn31Ms1Rl84oFgmRnL
 +anjSC1FFKiTUR7fIXa4I+WRTAg3iaKc+t628T2FdCloScrBkUrOTKGUx8i19drT7Bg1uea4J6e
 LBvgyRhiQ35wp4ugOSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX/Duv+kun9w7A
 fNwlBUUPHL55+R9ERk+7yrb98N4C0DudOtIJ/5aEpz/gbqockG+IVz2z8pAVI2mb1FZzbKUDU/o
 SWPqGnQxgWxnSmElZagKjC9XOKBGcJ0=
X-Proofpoint-GUID: m2GI1DckFwknMO880d7-X8n54nZGHc_C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020048

Add qcom,seca-tsens compatible string for the temperature sensor
in Qualcomm Seca SoC.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Use the qcom-tsens subject prefix

v1: https://lore.kernel.org/r/2d8b5fdcdff1f5d0df738d84773b0ed54159eee0.1795517630.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..a96f51feec87 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -78,6 +78,7 @@ properties:
               - qcom,sdm630-tsens
               - qcom,sdm670-tsens
               - qcom,sdm845-tsens
+              - qcom,seca-tsens
               - qcom,shikra-tsens
               - qcom,sm6115-tsens
               - qcom,sm6350-tsens

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

