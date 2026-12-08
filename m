Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755327;
	b=5ZUebmTSlrmGER/iRYv5eadZpFKCBPD5QVwk/ZaUWv4QbY96VNBU6qz+MtUfSPplbPJr
	 DwJytpxEFCzMW/gXEROo3N5WBzQsiDet0vSArLqVo3Z1dzxaVaQ9PwkAMLA2ixRYI6eA+
	 MWErnhDulhkVRN7L9YziIKeN7StiQeVDyAWVpoyE3R8dCJ3+0818+2qVxrnNvkqZeuglW
	 YoewbnP5sGR8gmMRPQwb1kgD0hktAJlcSbZLvib1wsWiD86fj1V+F5VftMuDDdr02xbwE
	 bAH9EWZ3zU1WYzlMNM+KnsDErJsF9HgzzyJIh9aDJZ53grUOnGv7x+PcdUr7o84XVWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755327;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2YyN5a7HrAclXdMoNLPpR9Y4F7eL7vTppFEFiD3zPco=;
	b=OrjA2e0ATa9+y4mg/fEK1fo/XKS9Uytas/6PsNsnW2OPx6QFv5jyrB5dIaMwewWtayXw
	 eVmBks0W4llIC0RFHvmvOF1Yo8Urbd3uIVESuBM4/5KmbiuDH8lb/pXGUTBHwavECeNGy
	 5s5VgdKYRgm76QSHMeINqDtZkKRFpJxrOkXzTvnlxoutgbw6YHsoG+7uSEEjubZbix8kb
	 iA0EmflEsh8OjfsrZwTUmMYlI9oynfdvQVe6cYMc3Mh90tpkuXB1O3LcbIl6sX1L7k24b
	 dZtXXXFX/OzwYI+QDK2LOy6rGsWK8KkeM/MfYYrb8NFfJ9TxGd/LTo8py+/4IvHlCtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCSQS1tR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEDC606A32D;
	Tue,  8 Dec 2026 18:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEDC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCSQS1tR
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8I8I3u2955788;
	Tue, 8 Dec 2026 18:42:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2YyN5a7HrAc
	lXdMoNLPpR9Y4F7eL7vTppFEFiD3zPco=; b=kCSQS1tR5GQbAUwkFo5PeYNhYY/
	wzuyjc8PHhSa2eENHHLKq+ScS4syV48egzOCvDVTeXzXwtTYjIW0o6NYCgcF9X3L
	tEGvCk7vouGg8ctkm7ALl8QxZpmNhg4+CTsXIyF1kzoQ0eRJKQFe/JKqN2ydcREl
	0c9NVk6erUMfGuaX3G3eobKlaMOOnbl8rQ/t9TaspwDAWtUuf2yn4/oMc6+L7Ztx
	mBNpYdlCWR8zt385Wuetfikp915DIfgwMG7ndUXZFyeSV6n2q4gbP6yfAbbtMpDc
	Cwn9DBf5Eb1z2k6qk0sizUSbRH1tQBkHBtOhh0fJdt8qiWpmOjO+6c4VYWQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jebeab6xn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 18:42:02 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Ifx8R1559545;
	Tue, 8 Dec 2026 18:41:59 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-pkumpatl-hyd.qualcomm.com [10.147.245.204])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B8IfxKF1559518
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 18:41:59 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 3914174)
	id 9681A636; Wed,  9 Dec 2026 00:11:58 +0530 (+0530)
From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Yijie Yang <yijie.yang@oss.qualcomm.com>
Subject: [PATCH v2 1/2] dt-bindings: arm: qcom: Add Maili SoC compatible
Date: Wed,  9 Dec 2026 00:11:54 +0530
Message-Id: <20261208184155.3615314-2-prasad.kumpatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
References: <20261208184155.3615314-1-prasad.kumpatla@oss.qualcomm.com>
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfX+54oBKLqoZd2
 8hRMC5oqUPmw11fRgXIjVV+x3AeYKpag5C4j4twBNy+oA8lq9DUdHTFuuYHeflzYWHG/Gxq6ujT
 OZyQZ4+3Pq/9W5ULCgr4Uae1HdQjvZVs1O/RInG12daBvs21GteJlc8Ao0d4gLL8m5flHqjZfv+
 vEfkPdgRLZNmOoNqV7K1UD7+PYyX1cDslvr2HZV3+/NgMTYVqnjeOod2J7wihmxXPjefgNnlhG6
 zxWNEfDx3xqRWdN2ryct32+hl9fok/5ja13h3NHfYnF970GI933Um/CmGB9wrgjEAI6X+4BsgYL
 LyBupnbqMsxAEd4QRqxDIOggat6Y+0ZrW3s/jJrq7DTqar2c+Ts1mfHZBfNaS1mLpz872GwuCsG
 8tyVPVLsSpYLG52zs7e6vimURxsu+SkyI8lrItjOFA/VOlsiDOuhcF/JudWWJIe9fFAhhKEcSn+
 BzVPA54qh1Q/4eBo0Gw==
X-Authority-Analysis: v=2.4 cv=UePE26SN c=1 sm=1 tr=0 ts=6b184f7a cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=Lq91TERXIwxsM4nGCtQA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA2NyBTYWx0ZWRfXwViB+St3Cp1r
 M2FpQWwsCBXOkBC3Ibbfo1jmYloKSzNiuUXDu1VAHOiruehuUZiJVLKnt73daPkaK4Cl+gJT+d+
 9w/KaT4WPa0qgvRtNHPgm+9/WCBqjuk=
X-Proofpoint-ORIG-GUID: 4sItz5hqgLqf12qISgZrtmnMQCBcQRMG
X-Proofpoint-GUID: 4sItz5hqgLqf12qISgZrtmnMQCBcQRMG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 phishscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080067

From: Yijie Yang <yijie.yang@oss.qualcomm.com>

Add the qcom,maili SoC compatible string to the QCOM SoC bindings.

Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index 23d12e07e20f..2055f266c08f 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -201,6 +201,9 @@ properties:
               - qcom,kaanapali-qrd
           - const: qcom,kaanapali
 
+      - items:
+          - const: qcom,maili
+
       - items:
           - enum:
               - qcom,kalambo-crd
-- 
2.34.1

