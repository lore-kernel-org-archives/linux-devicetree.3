Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095751;
	b=W1G8sX11xno+b48nLAORPztrApd+geg/fXSt+2IBsCday879xpC0qF0ILfM5xFpQpgp5
	 LeGcizn2FJetwSsJA/EeWqTODu04en6QV8B4IzsHUnS/qd5t7aCE/QoYn06Tgn8kd+/5D
	 +tZn8AFl3H4Pvh3mVjHXNoydWHZ6pR8bMIVJU5Spj1EFpmy9CAuU7BV3kN85/Ad/xTlo6
	 qHb6UM/uXbLL6i5UuzSDh+kskgxLl5ffX9ps4QssdGWuqOGKDhkaW/ZAxCrjHIIhfHtlf
	 gyqf8sqvtv5+ZaqYukAEhFMyJY/bROhNe9pTneyU/HR8MzpSxtDk2Mr0g+8C4C1b/4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095751;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=coxxx7IzNArFP9inD5AtmVNqzl4K8ctllwhHMRorqFM=;
	b=lU9yVos4GwHYRBXy0C6wtWrmdGPnu5traGmiy89JGVkyr8PoQXxyitbcTqeEKqj1fh85
	 XjT8njnJG3OMvcWYbJyOvYK8rMlkc/GEznkBEuYltMUGsd9/DvRqq+oy3QwGDUKf+Oa3q
	 fFVR+iUmiOJfvM4x2au7Ng2WJA57GavLRS8+Rlul/Mthv3lRlGLBg2ZE23UVU0606O49h
	 3c3U2cyOrDsU3J9qvFOpeGXl9pns5J8bXunlrw0IkIPeA1iflewcBJtqUp1Y48M5wMqm6
	 go4JmqVC1Xz1CI+9Lwn+1XXP6cCJnjI/fn48kVV4ryd27PVVFSRqAA2EAPrUJud3HDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OPUznZnc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nyg4H9Aq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B564F606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B564F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OPUznZnc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nyg4H9Aq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SNaK2769711
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:02:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	coxxx7IzNArFP9inD5AtmVNqzl4K8ctllwhHMRorqFM=; b=OPUznZncr/lMqUqY
	Ngj1P/13lEORh1i+xIU2qv0pq/HzTsiqW/Ome+4Zx00kfExiQeF3R9bpQ4V/UoEY
	P6L8oFUGaPXh1PsV6R0E3Sne60rFK0ae2gfWlQMxgf0Suvu6rcC08cK9VQ9IBA6U
	inIIhHVNcAVWdL8OwH3qDNbEK9DseKF1SIuTHLxcRC0+P7qdQcQPE6/0XVDnZ6sC
	FHIjhleT2phOX2+yuRsAQrm9nsaRcYF1kdoOapKgPtNNqtnSl4uRjC1kcJWU29s4
	bQls8wVHLo1x3ZEbkzxApEOz/JUDjKK8weRm1NahlyQs1gnZrKP3awHAw0EJaFJp
	L86TdA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrd4bu85k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:02:30 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc0ef5835eso460565a91.1
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798095749; x=1798700549; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=coxxx7IzNArFP9inD5AtmVNqzl4K8ctllwhHMRorqFM=;
        b=Nyg4H9AqvbTHrz1jGzBlbI0bKx2jpdBArb/q/ellLQagWpAEXYL1QSkn97bbCkyZY/
         YWQ3w+8Pw7cTlVwbfv92TsueMBg64Yi8zWmun77TIYef9fDbbWhKXCXisS+LRtSW0xsB
         enDhuZUg6TAXm/OHSQFX4HzU+N4tns1RyO9pUBen0+mhV7jNBip6MPAV0xR8iDDtnvmv
         g5i6OvefiBwhsJqyEQTlqzgYA8EYixqHMf2QeIkGtVU5wKA+xNqmkN8xwdjuwETPpyof
         BjPYlZTEUcBFZaENnd8V2MPPq/anr9BiztJ9+TE2oYDfp2f6sUwPj87LnaYiGDOOWkFt
         tTmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095749; x=1798700549;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=coxxx7IzNArFP9inD5AtmVNqzl4K8ctllwhHMRorqFM=;
        b=m/ymqHwfKlhD6mISfX3m337XcUsM4NBFOMbY//zUHfxHc0KzZXhIcjnEMM8kxVzKJ+
         8KE6fF/pbwa2nge5AFLHtsUAb/VOOuGu1H7DsDnGL+tNep9Kwcowbnxdr2zgmQx3lesJ
         9N5TNpBmWWy8vOeM/V/ARZrhQG5Gqz4b0gYgEQ2mjBo8ileQ1gapof9/6AcAtqDsC2B8
         dhwi4N5ZBMPXhHmke/btIhi/Jh9XiRBEHnBOY/7l4J7LHhPwpZFqNJeaR9tKZqMRANnK
         lxtqxt7nlqIiMl4j1+ouMU3U2ur4MBAF8JzuMH4meZeqkFqfWWEVUqLhfsodNbotfhqj
         QYJw==
X-Forwarded-Encrypted: i=1; AL+hErGhLXo9vaL9yJHzrH2CzdGST/sWqw4llvTOpUboFhqJUD1/eE0pHKNqfYIaIYMLwqo/CkSlXX9n3pbV@vger.kernel.org
X-Gm-Message-State: AB4q+uHMs8RKx+RJO6Uby1uDu28+YdJl4N0j8iAkbFIxG/ACQYPH7Epl
	KPYccGBLnE6pdDO6MlYypsWO/XJH6/Vx237xJ0nXMdvDBCjPiujinTS7P29ANDCFHl/kqUL2OuR
	mnG4ZNfWsHvg+ILPyw+8ieYjgRDrTvOLPY+BNDfLjYjJn8nM4/b/hBjAQgzM+KzAt
X-Gm-Gg: AZFdTZeGhqFTt1HyeRUwBTpEJljnkTOvGIVA/08TG6CzC7Bf6n2tlwf3qkOYNSbjAbJ
	xa1YxtqbPZDm+57ofwCcdLjW5AGQkczYG4AfE7odq934hT75URrhrpqYBFI+jYP2PQMFcwpYdrv
	KX3M0qBTPZ3pz9d1F6RslhKr2Qk7eHFxx1q9UlU9TJQFi4Pou9PW0K7k++wF4UDqj1S5bRuoBy7
	0ZEv4BQgMBVaP+z5njdyPjOzvxUxt/8faQGIoTAXgBdipAzgFJMkXX4rhCrK/6Hck9dVrX5fLV0
	L+1KWOed8wdqhFu6whwDWY4gQ6Mc/2CRUHFQ6R1FtjBlPHiPtmNBdWvSmrCxPFaApLboPn7sNSG
	f6yWLx26gnbXScjyNPRG78lKSpvkQJuxECY26c0X88EZGJzA5PZ4jLOUO6ZQ6nNeRIBXwR8LdG0
	6OyDw1YQvvCD2/MQ==
X-Received: by 2002:a17:90b:3846:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3bbbaebb50amr6728660a91.8.1798095749359;
        Wed, 23 Dec 2026 23:02:29 -0800 (PST)
X-Received: by 2002:a17:90b:3846:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3bbbaebb50amr6728634a91.8.1798095748859;
        Wed, 23 Dec 2026 23:02:28 -0800 (PST)
Received: from hu-raviravi-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d08f7c0sm13001120a12.1.2026.12.23.23.02.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:02:28 -0800 (PST)
From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:32:05 +0530
Subject: [PATCH 1/2] ASoC: dt-bindings: qcom,sm8250: Add Seca sound card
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
Message-Id: <20261224-seca-sndcard-v1-1-5591d3c2f757@oss.qualcomm.com>
References: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
In-Reply-To: <20261224-seca-sndcard-v1-0-5591d3c2f757@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: linux-arm-msm@vger.kernel.org, linux-sound@vger.kernel.org,
        devicetree@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-ORIG-GUID: YWvY_NRsZ3pb-yqlKysrJL94Y57cY-2l
X-Proofpoint-GUID: YWvY_NRsZ3pb-yqlKysrJL94Y57cY-2l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX/Wmumcm9+8Na
 /JPr+AmyF22iQx9vBsdBZ084RjUgFMwIvI9n/CD5dZzqS2IuTczcqXxT4C/A1531SaBtHh5A6Lu
 9oCksbAPn5QzFVK93zKUpLfK27+UVtY=
X-Authority-Analysis: v=2.4 cv=ANQlMPdo c=1 sm=1 tr=0 ts=6b2cc386 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Uv2ifwpYl8kaIgbjf0cA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyNyBTYWx0ZWRfX/0u4Onz1YBaW
 uu9W6eXnb44Cr2G1O+gk/7Km2LnZiZ3W2hpGJOj1wo3FPS9oNyfQWch4ds7kPojN8HYV+KygfXz
 QtAT5iY4cvezxVk1y6zRpODHXYofdi12T5nVMuLEFSfNNq/cBxCUUw/oe87sbG1lbEpk99bDcqQ
 eijaNgeQlMWAxtSWPhOsS13KvwbvZMb9v5gClrgV4/rORj079x6ujCiSFizy9mKTbV+z7bRbZBM
 KST5Whvd9BZHND+388ClW8Hiktwp00cTfggbse+3zSTb/RUbfFCyIvCT4txStlz5hjpQ1pep1Dm
 OZ5x3KjBYdPlntVV2P0MgOO1HrQgFA1M6BPjwMwtH5cJxak5HDWcyF0VT9M0SgMGXdF4hd8rgOO
 29nKYwIA0TpoqmmRyAwqLITotLM3meG1HYEVROAv0pEdxeF1XQWgN4nBn8AqSr/y62ghS1eimgZ
 uaEoxAI7FipPOUJrm0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 suspectscore=0 clxscore=1015 priorityscore=1501 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240027

Document the bindings for the Qualcomm Seca sound card.

Seca is a derivative of Nord and uses the same audio configuration, so
the bindings are the same as for other newer Qualcomm ADSP sound cards.
Keep them in the existing qcom,sm8250.yaml file.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index 2b8ee6220d23..e7dee87daf5f 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -60,6 +60,7 @@ properties:
           - qcom,sc8280xp-sndcard
           - qcom,sdm660-sndcard
           - qcom,sdm845-sndcard
+          - qcom,seca-sndcard
           - qcom,shikra-cqm-sndcard
           - qcom,shikra-cqs-sndcard
           - qcom,shikra-iqs-sndcard

-- 
2.34.1

