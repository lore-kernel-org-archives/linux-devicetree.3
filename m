Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728847;
	b=yYViwOTA+35yXBol+9oRaYqzYLUiNg4zufaWIgI1JgHLyLaLuigXJvy4CaO0k2gpChzs
	 WeSHYCy03KI+5CbWB8deAz+fLo8/mtVfIP59CqTw145qLvTucXJXih/wMjdRLb4cfWDNt
	 2jd5cvPomD0t906+kDwEo2HSgc0+IHRBqRfuhMwUOkLitTvw3SElehQeBqyvph0Ual4pg
	 6mSIsjEvUmlqPFkmdffeEBnheVUayVljAihQf08VveGqcqoVYONY1Ur5gQZYfu4rihJ+c
	 5Hke3q7wSM39nj/RlNiTL/n1N8vHx7sYM5mUYdUqVYUndDUkx4zNvpVEbRluDfMH/oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
	b=GG7V/Q9gEhtynGsCnV/1cX52c2eu9sy9Em3vmDRgCj/DcSn6uuWRWfPwibdLq2sP7oSo
	 Sih8sgn9uS0Q4vV5GVOIGFJhZH5bfZjfFqE+3TpQ8mZSOhZjdpyxTY57533QZgMRfgQvZ
	 Edv0WVYPD0oTcM7omKvHPD9bGJ+tD8cxtBg7Z7QeNCXTj16YsvtJ/n6BZVXm6LJbLHgim
	 JMn7POV5rHWNr8iaX7/ZYyKzulvWZhLlc4rVHaxGW6iilJu+bc/cSv6h+pnzCrdaGRhQ8
	 aIe8XAIEEclx32io/jf0NahIR7ZYbZwMg05M57JJeXVy3oBP8jNhRMWmry0DJSLdZzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h15hi4cZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHgawzLM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831E6606A690
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831E6606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h15hi4cZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MHgawzLM
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfmQP2243372
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=; b=h15hi4cZ+PplDETp
	FUgCh5Pi9sYBd4JK8kKdhzXNSZ0B2LmWMm0Rmr9FakU/yCjJikX9h0CDsBeVbjT5
	Qb57B+zcchbd039tnRfY6nr15NN53QKBX05MSPTIlaQMYwrWWdF2AUGtT2qGrHRQ
	z5KISJKWIlY2Oz6gPn61Ygpd8LwLuRddNV64Zyk1UdZpIhoRD/6c5ZM+zQt6/rAV
	FaRBB4pLjCmBxNl5nCaiOMpL4ca+QFOTMkyKp1TSiCktzC7x/2UZ5YriPoa95053
	JgNS2Uf3csw0dFTICIRlQ7QzO/SLPpK6uhiN/rPmi5b1EvgyqsAPzObycFhR+4D0
	N6mFuQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1u5pr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:05 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9528b562a8eso1144676285a.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:54:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728845; x=1799333645; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=MHgawzLMSRrZZ5ItPjc4jrTbdBHCeQ3bED3T8kmOn9HLGXR0/yFp5FsHzAbfEyLWTe
         ZhhkDRCFMHSGqVLa5IM/rjdeBcLOuc2Obije3tGFMymDk2zHa69ooBAlZJtEvE9JvZTN
         BnnP9FsQweqA7/uUySiYXb5uDcYap/KZFAwQCt0sVx/7B81Sm8ot3XBSwBSQXFjR1uE2
         NAIqj4VQMRfek5EhN/q1gO5BNqHcRrwc9APiy6SWEPXBIgXg4vUiuuqMkDAcxJ8CDnkO
         UP4rIF2ES/J+U+2ziI5bEkjqYT2dEJ7HdLNcXSLiwzEIpsHFicDljmsqUfzYfwpHbLO3
         1vwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728845; x=1799333645;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/6rKwFEVRrwLnR2ceBFo9BpraHRKwzysOg0BYpqHs7w=;
        b=e2VDeZfhgcCNtim4sYVyWxgSAg4cQ39ysdhptSwC9lqOCYTIx3qQ5iqNp5hbCsGiBd
         gpCHMcmLBv2Tibrs2cLW2u2co3hfxqxHjU/zmVaPBNyoNZL7BRhi7tAbRyp6aL9ke3F0
         ZLIoRf0NYYMSPeQx3AMET2PButO3g3PIFIqvtnv/O3VEGJZZOlFDpHhm72XHuWitPwAq
         lU0sD2/NHQD8xbvt7jvzMdMG14ykhtgKPmjdPT37YlLwUG0BN6NzLRukpIxpbBWaZymM
         qSPCqOtSZbzYHUs/RYQd/+gJv9ps9JBUIZl0JZWHoigfCSdsKSUtlauSzaYXM46oSnX+
         3Sgw==
X-Forwarded-Encrypted: i=1; AL+hErF4qAmSS3FG34WyWpIhRaqxT42jWg9i5HtgJbKUDrNqdgmMRHy1brF0efF/Nhyn7Vr2CHagcHQaVbdk@vger.kernel.org
X-Gm-Message-State: AB4q+uF+Db7+bRzSc71WlXv+5OdTxfc3CYLxCoIndr50x/A/qLcsyLY9
	EsXLMhXY8mbONOSEi9y1Zf6SYKVXFp6D/GsOI2pSCfGsUeU/xwYq8hT7HXnELlrTWOEfi+90tg9
	gZuP3+QpFUv6Eoe9vVLNEp+ERBHD/3JlpRBqPosZ+bf+OKcQ5HNwPehZZRubFOhHg
X-Gm-Gg: AZFdTZewTTDLhihQY+moLyyVP3cTACJYZukIeJXqK36nNv1qv/+len8Z2B6at+2dyP8
	VEfrTwGN816ahOh1fL2DKP/qzSFRg6MPXl6fAVRRSFeQ2tqBqzlKrh4y0inE0JugijM7qJ/4m9m
	N8y3XzRK8GKikszVlWtbg9szBJnx5PmxOG4rtVuodabOl1SFdUGUyfS0iR8uuuRNfSKpN7A/4xZ
	Sdk5wxma0OiAdQvESqxK0Lus/Rjx1NNpCGmeETEm32j6KPFFysT+T3S00ETNzzwx1QOsFhIxNx6
	y0NLcThCpg5j7vg84X++J3qJHBYR/C5VUsctM+w5JCfYsCkzN3q4lNdk9keAr8g0ZGlKA0GKjMr
	tq8NB9VWxgrrPUAsiI3V1ztP1EbNg4slpLN6ocPR7GySu+EM+OURRNpREzPYdoE+tV6QTMvFzda
	UOaTn56oz83h4zVlZPPvDFolbDhVyw/sRZcLOn20BBiFPzGdEji5v6Bz+y24PMSWZKdyPkBslx
X-Received: by 2002:a05:620a:4622:b0:954:5c6e:c555 with SMTP id af79cd13be357-9562c9bc282mr5637523185a.49.1798728844867;
        Thu, 31 Dec 2026 06:54:04 -0800 (PST)
X-Received: by 2002:a05:620a:4622:b0:954:5c6e:c555 with SMTP id af79cd13be357-9562c9bc282mr5637517085a.49.1798728844271;
        Thu, 31 Dec 2026 06:54:04 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:03 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:53:51 +0200
Subject: [PATCH v3 1/4] dt-bindings: usb: ci-hdrc-usb2: allow the HSIC PHY
 as the ULPI child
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
Message-Id: <20261231-msm8974-hsic-chipidea-v3-1-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1374;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xeh7kvD92abomWgJN2AlWJfxHmc7n9JDbaL1aA4HrxE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyFEVdJTfioNKqWtyScQoEE1wX6GnX8XU5ld
 vT5QZRDad2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZshQAKCRCLPIo+Aiko
 1T5fB/9WT5PSKJnhN4ed1F4MznK4oiNes01XeqPnEB3jl8OtCubronj8Pw/b7JpXbUaIM27JBp2
 WkJCTzaG0cMC7rcTuY5VbPj/hzxJzCKFFwSmVdTsvlVzAVBzohapB/fEtqAGiEJC1SPx0eQJeEr
 pflcL22OiedeX4Z7pBUc8xN9iKdOW3X07qxqForCNeIqNAE04UwDqzDTO/D2vqsaKZx6FmZnNhT
 Qx94hiF2GVTd+6otFYGzltUfUhv57tgC9ZRoPEtb7aF/K+FvMTJmaPGpdoZ/Vgbyil7nvLdiGbA
 TKJFu7iCmqljo/pAxjxp6CjdXMAChVnpDeGPa27F6Ti0+pJs
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: krvSNBTvSjEBgEaRFpd4ti-rtxdb_SYs
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b366c8d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=PYw3GZkS7KwsNStVb70A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX58Vd5lBdS6Gv
 n7sCiHUJy71EUDQa202n9+2Mp+9gmiMTlQKcWhfauLmg0gEaq2z6tHx0oRxvTHhI64HiJgbryct
 G+YIYX0fueyfiAKm/KLs2nMX4AjK0g5BcJT8tI4x8HTNDtQURgbYn68XszBDDHBWT5Hu4nakdoA
 hkLJ5WTnNsM+a67OUSJxOWVhSt9jkb6zigCnLa2uBuierXdCv8V78bK1YxNgLJ+2NKuLF5hDsCB
 WhsCtr3tYhVQoUJNs1r9SZMBJI71MhWnGUX/6Tud9nKzK6/WJPZsk7YeEWzwTJWtbE7xSFuWv3s
 r/B4XyRROy2+R4xpySh0gmIyw1pUiv9o70mix2JRk8d8Qk9K6hV1bIKiNRJWGApVywffnobR7pU
 hxhjLN/OgmNbKnsjvMP4vSNLk9bZfk9nmC6ksVkElipETjN8lkptoeqfByygdA0CplXql42cfcf
 PbZ8Hh/JpgBWAQ9T7GQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX7ee8/zEFehdQ
 riIhH73Q980OLfdmncIOe7VIKYmv2e+ALeQ6saH6x+I4p3ntR0EcolgWmfD58IYIHCo4bmTsRQg
 DeZ/ILEdDm1Hpy3RScHuELxyx00rGXI=
X-Proofpoint-ORIG-GUID: krvSNBTvSjEBgEaRFpd4ti-rtxdb_SYs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310059

The Qualcomm HSIC USB PHY (qcom,usb-hsic-phy.yaml) is a ULPI device: its
driver is a ulpi_driver, so the PHY node must be a child of the chipidea
controller's ulpi node. The ci-hdrc-usb2 schema however hard-codes the
ULPI phy child to the qcom,usb-hs-phy.yaml schema, so any HSIC
controller instance fails validation with bogus clock/reset/compatible
errors.

Allow the ULPI phy child node to match either the HS PHY or the HSIC
PHY schema.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
index 18f828e4d6df..54c8fd070b12 100644
--- a/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
+++ b/Documentation/devicetree/bindings/usb/ci-hdrc-usb2.yaml
@@ -83,7 +83,9 @@ properties:
       "^phy(-[0-9])?$":
         description: The phy child node for Qcom chips.
         type: object
-        $ref: /schemas/phy/qcom,usb-hs-phy.yaml
+        oneOf:
+          - $ref: /schemas/phy/qcom,usb-hs-phy.yaml
+          - $ref: /schemas/phy/qcom,usb-hsic-phy.yaml
 
 required:
   - compatible

-- 
2.47.3

