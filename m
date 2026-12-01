Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129296;
	b=clYaxk4MlgxY6ewbpnZAv2as70XgfEi8OqYgVB5bav/yxUvqvrAN905B9VCiSoSsPxuS
	 bPHnGsWUqPlg8NfpHuRgA35EVnLYVcftvhIIP6iia+jnHNOe5YofyAEB+U7p5zibtZ1Q8
	 KbMHLewQxXzwGcfWJXgduCMi8cu6DPqPQh2B9s8hszcgVP+levQlTk5VclXhvN8shI7ro
	 qR5L3kxfIpQ0KIjG1v+cHl0elaJihqaFtQheOim6BlLgDIXs+keDUCgkF2T2dwFRsXPgW
	 TbW3P7o1iaZO754lKeDI4b4vhyb40za2ik5lY4559JVN4t/3DbRZP5Q1EqB6MF7LF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=XHN1mU0/TJVBERD/4r19D7QoOTbliB40NZ6FHux1WJo3JMtZS5o8MZuOahTJDNfaunke
	 VvbYnp4nSjUcrjx8633XX5kqVPRk27LramUNpzq7K1Lw5W8bqD7/0OL2nMW1zv8bDNCc8
	 gz8FGLmNUhyfxrmHoAu3bkiRpjYXkiyCG8NB3B7HBO6xWgdNkIzwjbqNBsMRitLE6EqBr
	 qGfFQyx4G6vO+YKZciPw8o4yMCkDWjP2VctZBt1LEeePSjvfu6OgfNs/D0pezC9PXiDkZ
	 KOmoXGuYR9qqXq41G5ULmAc2cANShd5X1LXnibbdAKwLXyCiXzz7OWdzPHIdHVf1u9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="K//I/jmt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVNxh3JO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C8F60A2608
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 12:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51C8F60A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K//I/jmt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVNxh3JO
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQBMd3857020
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 12:48:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=K//I/jmt3jMYAw18dARgdB/xaXB
	Nxc1Q1Gq9AyM1yFaIQS9lZH4HRKuqTP22iDI/ORiMTxN+forwlubGv3nwQAtsJc/
	DxC/AiGoUyERJJsAVjYrIM46E9CRLrJ19InAzATPWl/1lJlH8UviB1+r+0b+pcKc
	4FQJfkTbuu3m6sqDMSBEd/+OwxAnwfTWZVbH6yJwXMr/plpGA2s52XwqKmSg7FwA
	vBcDa3pf7F8Ju10fBaSvWSgnH+UzLbLIrqrII3kGC5Vt3ag6AhhTzk9e1V/g2MKb
	hEmXMp9LIjKkni7XVmNWgHAuLA5NmvKT8PrXe+9J5PPlDbkQ0IUEiT6zgMg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng14h4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:48:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94967c6d4f4so1329556485a.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 04:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129293; x=1796734093; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=UVNxh3JO2Wy2O2fzytr3yo4YW2+H1qhicWje/iKdchTVK65MqvOv5YAJl/DEi2RvEA
         fM6yK98wMByi4q5UxtTd9moyvy3rBAxCnXmxb/tRpvIum0NnzzWcQKiaczNJeo3NkPo2
         HbaQAgJn5Djr0T962kSXPjsN9oq1RV2BMLp+cCT1o6i2bgSUiiqPnoRfgiJ0wbwTOwC8
         vLusnH6XMozRcqt946MBTOy1ahzM/j9ut/wwTdsJ6KwAGhTbrmFsuRoBZmcvwXoTBY12
         m/NEeWhIIjsUrXnY6oDmDsTN6SXWAKC71auyqnFN5z8ZmgKGwiqYfrLXdGTR31tPkG+p
         5PQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129293; x=1796734093;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=XCN3SYH9RIEH6jmqRvZ2M/jfP7gMK8CKMSmq1kaWovamQMjz1mCqS7LS4YB2nhphjD
         DFpZFY8r/+I1HrNei1h4Crc7ZeGd81ljaLfs9vdAXYWJA/Ecmg0cuW4HkZR7VEOo5mTg
         HSXdJCAEKj0KleHjsANKsnLOM/C3O4Q4kEsmVV3CK/Rr0OfQgCIsGBgqTRla2bvdzsFM
         Xvyt9YuO44dKf7a8Ldr5tvEAvkL3Dz3eqmSXmLLoPQQA/dXVIwECRD5WV6bcIiTTlcQi
         gofxoSeunBKv/qlcbQbpKsSJtRsjQ8kj5rAiDU+YhXTv1L41s3KwX4OKjUBJkYN+O4ty
         o43w==
X-Forwarded-Encrypted: i=1; AL+hErEyBoYcGffng1EN0TEg5lzFOX0TvgBD5GCjIiQmHEtlbdsQvRlJLMa082FN7xHfu020ydCIkVn4wo1i@vger.kernel.org
X-Gm-Message-State: APuU4Z/wqB465uD1s2gUvrZq04WltAPX2DgJ1OYD0U6xzFBZJYsxpeFi
	aASlKy6/ZUM7JpGbWEv1FhXrLav1SuajYtZLbgYRsuLsW5jL07sPkOh1OSGhlxvC5jEpY9IJxxB
	jFh2/kXj/9wQo0Tpi8lGc+6bD6h92LqdZI2JeAAojdcghV/tC9/ydpNLlf6jOlSuq
X-Gm-Gg: AZFdTZdFBGiZtSXsRSkeMqqNsKzRsoGeBv7uf4rjHDaSTOTc1Yz2xXKe8Jnn4OFO5J1
	rCnBVGHu11Z1S3Di2yhrFFOwkEa86L8SkiZhf9PAw0oePFXjP7e5dBB8hn0GdNLyRDp7AO5mW6x
	pp9/PbPFQUa7SFaaBqnasAvsKMMyWhD/Ck2KDEF6q7LYGfu+5lSRClDQjwZ5WeNAOoluTh8gb+R
	H9F/IMpim1iOb5sKzYgPaBbXjTQzzBxutRtMO173onvoLd0yaB7mfmmwtlygf/s3s9ZeADfh3JH
	F8QOlXCk3kZmCK57taDu4zW6E6pAjfTExCMuBq5oPa+uhh5Z2vJtrEn56YF26j8TLdF6375UcFq
	MBV6e8nzMj8/zEnNcBVH/wUj/9bKvOJ/WMwXwlEC0R/K629/UyZEXGUBQ2QOQ08fI
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr7129437485a.15.1796129293565;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
X-Received: by 2002:a05:620a:40cd:b0:949:5c62:e775 with SMTP id af79cd13be357-949ba9b991fmr7129432285a.15.1796129293097;
        Tue, 01 Dec 2026 04:48:13 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a9687sm1131892375e9.10.2026.12.01.04.48.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:48:12 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v4 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Tue,  1 Dec 2026 12:47:34 +0000
Message-ID: <20261201124753.196748-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261201124753.196748-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: 3dnnoebccpuNjSSuUPn6S9_KR1ELLqWW
X-Proofpoint-GUID: 3dnnoebccpuNjSSuUPn6S9_KR1ELLqWW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX7/DLKSHQvzQc
 e1kPHV5/lew5T97wc1bUE9yr3sJuzdXHN0iHsPt6utv0X8WZjjlpWK7XpdLxgWj/cq2JpL2P3W2
 5SsvkF9UOvkeIKkmXKnz+qmRI9Ypt4vyCoXgjhdMku7VUkbXGww9oGv4TwAVRoENa9NU+d4HYbk
 PJ4mq2ZBbVkBzn4yLc5+P6KRuUT94A08do3HX6V0AZ5hTvKhShOJ/odcCd/gJ+DkYPE2FTEGmYH
 TJJ2gs/H3ywnVZt73JjbPye+2KGUDtTPbrivRjR5Qn1ssfInvm3aYahNANzaCW8WMwrF4JD2Aq8
 bmhrtpQC1Ui0gmD7Mia/bo2YyVL9ekRSouZK96MZbgPjn66jMynbgS9KUGJhpOEwDT6KdncZGJc
 3QlpWEPTbe9nLRIqcZVLgyBbnCpYv7YndiHR0Rbw/gGCc/gmBcfGGXyMgxcLaUWCmhFjfYhO+NS
 ngw1w0hN5MbPv2RXpCw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXyQ59Pf3UIczY
 rRZPaO7+IjdA6V0Y10ca5Kg39ZXfi52ei1QfveBWpSsgEjbEwfxwgjFvUDMTcuMDdAb9O3OpdV6
 h3EBDVjEWVg1T6iBOEogZrE1pwAyt4s=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ec20e cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

