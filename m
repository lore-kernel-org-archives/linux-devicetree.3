Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796115756;
	b=3OGz/3T8sXDq/Vt9LvNxe8NfxUD63OALEgs6LRbSmJ0BfRdLD5wPP+L8T0SgU7Y5RpUA
	 BgO2EjPL32NqAxU+qCS0L4CG9kISaHV/9evIsO2uXCwMX7jCaJe/8twogWLSAtu1j2dKP
	 8f2Q6wEih4/8ldMxAJxLovRnNTCcfy3RxRGR/HDvbMC6NIsTxoqsnMXBaDQ2gprBroeqk
	 wOlACqXWOkYa/xAKj8g2P5UVnXtj4sYPNm/LSLJsMkVY+OVCxAMiOu5zNgQ2RjDaM3Cmo
	 Y6DLjZu1Qjte4bqozW8GQ5857DM06gm6K2NVU80sBm3QPHsFvbwY94pemm8qNnPOORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796115756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
	b=MoFKquNrhy0Jgj7JGKuWPLKzQbIiDLYY5zs0K0DXL1zfdWSon+xHaWh9WDkTSBpkrQAH
	 M0u15ZLoZVPJMxB+LyPHiM71gtFxtGcvfB5SqEZnz6omzvpSF2aggIbOAEfynEwV7+PQY
	 PwfgbQHfYFLs69bUaolvb5fGEwSlQB/Uz1XvPLKDbPb9fCr6VxAnKGpDY/pwugYlylloR
	 Ic+ZvLhyl+WKgVsVtN+T+DycEBzcUJbxNdqIT2uKEJ7767ZrZrt6OcH/eSjU0hjJ8Krp3
	 Jpk8LrdmermLvkVTumY8Nm8wJWAlxkmETeO7vuvQmu2ZTtYWdMYq05agI6GG5kIKnVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfasrCm4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIy7G+XS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72B9606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 09:02:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72B9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfasrCm4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NIy7G+XS
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18LOeF3573206
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 09:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodW
	NY6ihkbs=; b=MfasrCm4CPkLMGdHcyEUrVsocECkKGEV9cGL3lptfPt5FKnnGEf
	aYof7McbNuHcQsyGRDCwCqy397jGgJx5cfsvUEiSvnvUoA0Rc/U452eQBH1WnCP6
	QZlJLXbkCJaUFOTNlMDRfjpbk+x97RF2ZD6ilomLtFALt3voy416sS/ebNUgeCxw
	2m4vD2r7xbSDGiT7Ik2XydjB+9980XXXsc70m1Y5YwRf7CX2Amhs0sJQYZ55OF+y
	/mGNmC3J5WPNzBTEFU1R6O409uuyzYuM43DGkmOWmE/KJsfyIy67gEjivrh19SOA
	X/Ks35A6upiWlKedyEiL2TawHe7Vo4rSFSQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng05yb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:02:33 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so15575760a91.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 01:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796115753; x=1796720553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
        b=NIy7G+XSKqvK95uZhEGbS4Ay/fAMvJJgvQUvHMnWgftbgoGC9+JW75pWOY3+/vwcp+
         UZfLMN4KhCQG728RUHfbYCtOQiYdiWVLQNkSP0qJ6xLWTD0C7kYUEu6m/KfO5BAsO8T9
         xJNrYkUaKcwln1dxTc9o/sPg7aSgpWfafy2KJE8+e9LbXaOIji57JwCl2QVcA0pQB4Pm
         m5zIKGB9n0CVbzCbnkmtN7+B3GkJEeuk4Kp5gYOTBbKaFGeLC1q3gCoPQWBmlbGVct+c
         uGqOvo/4sMK3uW0AMawmQuH7x/zQW1KwPhPwdLnFfvRXmtJ65rMUwZMBCmO+Utgrr9Fo
         Xamg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796115753; x=1796720553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
        b=wq3zBXO4wuKCFOE0XeinUWhC/odLEm0ssC62xFyJA53jM2aUSpm7vhCxmQbmvs45Mt
         8tVLNYdVEm1ONpSEw4Ek2yn1/6jhc43kIKxVfQ/C6aa0vP0BdsYAzXJBHTFVFOISuy0k
         iOwYxjTIzwrjtPgwHQWpD3UQYuzpnC+CCG+6oenbq65aP+ysYaxzAfZIguS5TaQZHigK
         DH5vk2AXOQhdkzP7vbMEFasU696sjlGjHJe62W4/CSFX7kVmkl+rK7RkGOpZWR/sUDRk
         P+dYGZAqBviSu7ZJn6HvbUEHN4Ro3/luc9Y8RY3uOWHD/b7BJgzQAGwFUO5/lFGaD/nW
         S68Q==
X-Forwarded-Encrypted: i=1; AL+hErHL2tkrTDiIbKlR2jmer5ziR/D2rr6d1cEhYm11JA7f7kRLM39xrz2dwSoR8U/txwpa5XySC/6NYvxx@vger.kernel.org
X-Gm-Message-State: APuU4Z+XnllsDgs8JmUJwQCaLa/NXynq3O9f1bmZ2AWWEdg6bPtB9Qe6
	CrO/AoqfEbHAAJtQ7e86RcFb4jJw+vsgAYCzw4G+Jk/vZMhAMVO5RZ/d8hy7e+9X3pO7G2r31VL
	qF0/qAubUL0YVVvNgaYHhcH0xrcrDQRu/zTZW9OyAzRmAyYz5LKXmFtdakEL/8GIb
X-Gm-Gg: AZFdTZcziPHZojSL69CYLjl3QiN34fKwcs9hUluco5yAozpgxrh+yU1VBa3mnmSouqF
	ylDtmAsYU1dKWH48iW4tubsPLFlQJWMiWFpTW432aGJD5+Foh1iGyZDuMsWSP78+4/jOrzOIIYb
	i3faEsC7Q0Ec9BwpdidJlPAWPFVR2AbkwZLdtUrqPbnT7dAwaIzThFWLpo8RIurar7JKcWxloWs
	WNfnIPfotQmLia+JiFImWcF6knySn8mvU3Jg4fKhVciMYniA1r8GZ4xXkamHPPdxBX8PBqGSX/z
	E2A17uyiK/j40xCxThBoP0oUe59234I7a/r32V+oO9zaIx+gjOxWG6TLh9V7O5PezY7TmH/Y6wE
	0OhfBL4n9bqNYzfLW/OMsB0+cS3T4lWAEUUG0SQztHLi1K/qHYuX9nGJuT8DOAc0OUOW1PDQrYk
	BhAUCUZe8Yt58EI0KARR5j8slyRdQEAu0n
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b41c8d9280mr32688549a91.20.1796115753305;
        Tue, 01 Dec 2026 01:02:33 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id 98e67ed59e1d1-3b41c8d9280mr32688523a91.20.1796115752825;
        Tue, 01 Dec 2026 01:02:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d002a77sm19099763a12.16.2026.12.01.01.02.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:02:32 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
Date: Tue,  1 Dec 2026 17:02:19 +0800
Message-ID: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: YfGA6BZzsHMpjJP99pg_ypTYAnx4eXKU
X-Proofpoint-GUID: YfGA6BZzsHMpjJP99pg_ypTYAnx4eXKU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX4RJOr6lMRE+I
 qx6EVaPfFY17Ao2fnjnRnYDQzfnzL4+eQdC4VBUzG+U5jAqCLmEb52zDqT6UMRUd4DMsRaYrXkJ
 WmlD6uUe6N1qxQaHPVuExJxmrK9EGXXb4g6pZ3CguLZt3gvTTTrdTetxNflg3gr71Si7PhKdSx5
 30Ljv2trXAdXKw3NQc7hmzWEhD9rVE/8l9J2JmmF6CO8zNU8B9nraQ25QInPpn5CKe/tqAIj8mR
 IbzTElhuP0qH6jY7zNRtcnvGQUaFhEz13Pa8392nHl8O9Z1ibBe083MjJzBugccEbOZym9siag8
 RjvHDj05CB+MF+H4QkcB5wWKg9JfowuV27xdhFQ12RzSAQTueDPKOJ/zEFqJKU9mOKwW5fbNds+
 lzSVJtQpFA2AGFJ523roXMQMkqwF9c6GPULt/SEI8m68ZWksX1/2f9YRFSYDNowouGlO2wvAEGY
 Fp9YnU8foMBfR952/NA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfXx5rfu2edDZMs
 4YGK7Ti4T5j1HlLUdWFmSngyj/SoBYmQYUYkQNGLbzGr8UihaBANDfQfS9PkQaZLkKKBDmUYRQ5
 nm+pwTr3WIqcE48fu/WSBmIGNVOOLLM=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0e8d2a cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=vKo5XRuFOrhUANs-OLgA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010035

Nord has three ADSP instances. Add labels for adsp1 and adsp2.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
index 6b6ad95d5cf4..6db0e95475db 100644
--- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
+++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
@@ -33,6 +33,8 @@ properties:
   label:
     enum:
       - adsp
+      - adsp1
+      - adsp2
       - mdsp
       - sdsp
       - cdsp
-- 
2.43.0

