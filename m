Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780729;
	b=C2/eLf2b2m/bZRDhTsL6YmQwetR1Lj5FSkl51n6OQHHDEcNT0wqu7ym26nbBHAmiIfaT
	 ZD4JUp92hcgt0rknQMdtbTXFEjf1iENdmgmDLc+F6pV97wSv4DoOT0RCwkvIqdUpDmuhI
	 JRR3JJEqZNNiYKjNWVv0WXcNBLsWX48YT9i45XcPTjZoCUPzYnCz9wY0T7p9iGuPpcKnE
	 XOr0eSr0nmYoJgVtP9OQitJ8ThQ89QhE5deKIkrbzWzPaycmLXcHQ/qykqJxYLzmiWjN6
	 xLfhRkLQgnWC43wAed14Eur86kmdSgYPk9U6jqoD9sn0QK3oJIrdeI8vFjXtJl5ipWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780729;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=;
	b=ORx6rT2sSD4key2Qw8cyrloVYFGLOkGN5cQqz44r2KX77Kq+GfAUZRrNFbRp9zHj9um/
	 gmOa+58Gwax3wM7GSKHcCCx6kmpEPC7Om2thEzMLwB5cMpgKwUS8sjz1ExwanmYgmiQtU
	 KioG/BexrT5ixtdmI+cnIiKHqrfXheuWjx7LdRrPqe3qjxyDL1IcESMpNCJk5mzGi+WL3
	 r81il9GVbsqCwuAEEzgMAAQEaMNsF4I253ElgE2WLZ/o8q31MtWXexR+RJl64s4rg2imm
	 Y1fqIM7cCvhPa33dvP/4INICm8H4O02r0GruEPgyWB6GqRtotC0KD1M0ppKi4RopVfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dDeg8sqw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MKGr1lKv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8030606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 01:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8030606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dDeg8sqw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MKGr1lKv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Kk0lu403099
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 01:45:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=; b=dDeg8sqwQMzCzwCp
	EebGKYXnZbbupoGQPv2Pl/Gd0csUY74WzbbNt2vavQXOBwtucQsFVWVupQXi9SNO
	nZCiKdZ3IUWgQUC/7P/qGzgzut9tYL1UETp90caAMQIUu+Br5pYZOQ89yUzt3s5A
	Sx5S005yXgoq25Zntc2O3nmMSUokgCS6iwfClw9LdJ++xQ5wlZu1K6MblU94dQac
	xs6R1zkzUf7dtumlHrNSKwHSExutwj+53hs/u7LsWwWWohbUxVDqt6kLfUZxitaw
	jwr/G4iGcxDWWutqfx+NOMSE1XiirCmZ+zbx+ySaEcFI8aBN14dH7Ir/kxodNGoq
	adPRSw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nbwq3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:45:27 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e386028a0bso348965b3a.2
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 17:45:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796780726; x=1797385526; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=;
        b=MKGr1lKvwRUdWwk3S5SWVZpH8kutdi6wsNJnJZe1RpHMRXiGvxCpWCYLuBs/Z6eEfe
         Vs61ZBDvfGuwMExMFddrrKJKzq35h0lA3nE5QobQzi5IVSR+rwsQtESc3lpU4S0n7761
         M5POouayg+ksrE5XyuPw2GeQbayktdsixqGlfO2JVr8oXimmSrqZEkT5OKKUZc8y3/sb
         s0RdzZCjSVX67/LeEC3HdEqjljOaULClA2BxfeW1LCacPRi+BjL+V7/PymyKmQXjNGeT
         cmhxjVxlWGQS5ur3jr42oVrxQnmXQoj7W6I3caTTy1ykj5DBWX4g/kHC/E4OvSwSAh8f
         ED1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796780726; x=1797385526;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWl/xAYQikpukswV34CkHwegQbk1x4jN7ZLVZlA1bDw=;
        b=pExGSXV/fSjxBH9BAIa87C4Shol1L2oU96zuc6+ltt0HD/t8ShaCFqiEEGMMaw9ONA
         7hCj/y5c0qshdiYtYKPrGk8es646k62T2If63qVymWz61DP+RaWv3EqtNtwWGTiEEC1A
         NXGnjw55ORb1uRsWw+tM0MYp2u2rrU50iTaYmei1q8/nCZwWQjtLwLw2xVbvI9NLMsFG
         2wrbRb0qH2OTNTS8iZ71osoUPjJxAN5NlDjXHt8Bb5pgcRktMEb/DmOo28C447qwBcwZ
         mk6D5M5H6AFJUUlW+2lN5Xhk/ZxdDnKOn22Y1raPRrM6CtqisxFIn/dr6q+6xEgXH2fb
         NDyg==
X-Forwarded-Encrypted: i=1; AL+hErHIdCZNuXzjqRcvuFwiCsTuiG7AxXj3shkglb5JLk+vuOe47hKrFeLNoIGVZ4HrAEMtWcpLvwnKiaKN@vger.kernel.org
X-Gm-Message-State: AB4q+uETwqDHYJMn11HFfNjcl3wZ1dkqAll12wvAaOLRiKgOvloalWH4
	ZJvMIZeWw40dYNz4aOVyYakgUXaqQCmFj4xjkQusrHQFPDV1mSKVo5mRfpEG+eJkvBt99B5vCiL
	ftNqfx8tIVmaeubkkRVVAA1y0bPjExGmHGIPPdLfz4/YwfO+Y0yDorHm0EWeWfNO8wfWXo//Fv/
	c=
X-Gm-Gg: AZFdTZfKZJnLwtPQfrNP1ptJz7AQS8W2NcrBmserCutgDxRrrhz4UtkuC0fycPDQ6WP
	3QlDMD8k3f6U1Xad8h6RtjF7t+pJ/pO5T99Ye1Tc6CLATSWYyR/567OAuoSilSLfRkJra9VBPXH
	vqmYv82A8/lLQ66NkgPlaIHafYa5Cw2blJpIXqYG7Pim0V0vOzikcS+3caaQy2DJyVJ12oCKXyU
	RQZrFTcyGzLZQOhwSLh7XA2qnxfe87/yMDZF1+5WCOfEUW0/f+Az+FqWqAgpyqI3XCuz36mkCqE
	otW/puY4FPp4eugkPgU0EeEyX2Ol/L7YWgbVTNYpwQAv3xuJIFjkID1zHbZ59yFzu32YDYp+Ihb
	dEMB64qubk21J68KUExyRKFOELoaFLSAlFo3KVWxevGgefSmp0nW5bjJAGK5TTBMORPVuLEvdAK
	Da92ih+SqTNSvXWaP3dNWW3dIPM4okiKGPrek=
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr12593145ad.40.1796780726156;
        Tue, 08 Dec 2026 17:45:26 -0800 (PST)
X-Received: by 2002:a17:902:c404:b0:2e9:66f6:7894 with SMTP id d9443c01a7336-2f42c427c46mr12592815ad.40.1796780725691;
        Tue, 08 Dec 2026 17:45:25 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5c31sm4794575ad.16.2026.12.08.17.45.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:45:24 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 09:44:47 +0800
Subject: [PATCH v3 1/2] dt-bindings: arm: qcom,coresight-ctcu: Add Eliza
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
Message-Id: <20261209-add-coresight-nodes-for-eliza-v3-1-27c6c426b49f@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Jie Gan <jie.gan@oss.qualcomm.com>
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796780714; l=931;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=ArTSBd/bxkjIQv1WNpNT2HfPPQSsnkVO47G2pj30KCE=;
 b=iOPG+4rjz/KHUFpDBQIc5w4/Eq5q2vI92uZL78EebfI19HR+3C59MSKz2jC+c3MCnKXYoGGql
 NMCRLvH8DimCzfspOJm6eet+aQ+Y1lX1VHekfj9S+Q4/fjqCTvd0i/V
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-ORIG-GUID: Lx23GHoM9oxm1NgGIjsgFznfA4Daycx6
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b18b2b7 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iCxfB9uofQ-l6sdUC70A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfXySRA5em2VAB0
 gAKeMqI9LyA8QoZyymCknlpylGgoCJOnpmV914kk/Sd/cjFwwp2IYhM9UmuiB2PvbEt4/xl7+pB
 JrhRrVynteJ3WHL7N1kne+LTd2Yrdq4=
X-Proofpoint-GUID: Lx23GHoM9oxm1NgGIjsgFznfA4Daycx6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAwNiBTYWx0ZWRfXzsN3tE7SzUZa
 Vx7aicCA42FFRotkdHgrpFJyH+ZOqOp4Q4jmMmBfL1t2YUTPOAS4r9UmJFz87SaaK4fOVcJUmIO
 zgYTMtaiHV8dlRUQApmwFhpaNcBILjjScbvgMQJtoX+FiBRYcg+OJ7RCCltVmLH4Z0poly/88jO
 LKPhxTne+cf7wQtOGIw8cXZ6mwRuU9UIomAAPGzOrhom9D18oBd93moanNkInP2I27FBJ4k+/5p
 IJw4fkDKBrNEeFE+Td31Kz5+vTBYk9HMr4WauF+cGrRdFAFs14gjYMEEL63Zit18liTD53smbil
 2Tl6h5IV4n8vdRzTn/IZkGjTDWQ6E7hi5Q35J5OSMMrJ5rq3wcu4UebLAfFP8q6tHOa/Bw3xb7u
 SCGbetH6GE7mO8gUaVhZ37E4fBHY7Zgz/NtDjePMo0K68RTY1hUS9t2ue1T3QzPPcHFQu1ZPJJ+
 c5YLuPsnRGX8OoNxgfA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090006

The CTCU device for eliza shares the same configurations as SA8775p.
Add a fallback to enable the CTCU for eliza to utilize the compatible
of the SA8775p.

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
index 335a8e1a5a9e..23b290c097f7 100644
--- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
@@ -29,6 +29,7 @@ properties:
     oneOf:
       - items:
           - enum:
+              - qcom,eliza-ctcu
               - qcom,glymur-ctcu
               - qcom,kaanapali-ctcu
               - qcom,qcs8300-ctcu

-- 
2.34.1

