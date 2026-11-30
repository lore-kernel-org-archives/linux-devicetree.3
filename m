Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074273;
	b=tWxS49BtpBDygqxUFj+UZewj7LrxGP6WjD3NhkPao66AzZnoJAXgaQ7zR+W6J9Jas1ls
	 gDoJqXy9lfMkMHeRXo0m56LohYbQjoVFaOryVvk6moJ4HLIfbbYThPS6Kq4L6VtgHoIhV
	 FHtrvpUCVpyNazcb/NsSKhJMyelLWTe36YeU6ocUgNtbcmxRM1nz3tFFjq0jBGJjaFSrk
	 K/d7iOyogkcqfcsn8GR6b51e/w6HCOf3tZkmvQA61Ff2hArMOeXGVHNyQNrjsoDMVuKUf
	 c6OSSYxe/KEl9ZOTyANbu3AR1yP/78iuIkrEeCiqpFGxgEI8XnlrXzSqic7bHpvRHdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074273;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
	b=RDhdYL4MsnU0vrEsiPLBWfhB8ZHZTCjGhzlplNofoXlBjND70y1b7UD6ADB7z8mC5CyH
	 f/Rn09z4BQFaHDmniDQSFaB1EEqdWLU5cdGcSomySQQ9z0sSHe/ob2xS12fBXTZvWCQbu
	 legzzLtpxHxUTwUksK0Y6FHFhJvWZZDCi0oE5r0yDf4Jlkg6sPwOaXmUuCCJxFnKdf0LQ
	 K09jQSQBG/LZwvSrs8xQ5pxgX68tHp5/f0yK1lup17QyZyCnMIOX1B6Akj9ewEp3HJlVs
	 y177bxNDuSwqkN8eEcodzMTkTo4TXjs/gLsHaIhSe9LCSxxgRVuzULU1bYQ8ztJr4qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nInNiKMT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkIhyMAD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C65D606A327
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C65D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nInNiKMT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkIhyMAD
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQMGx3186535
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=; b=nInNiKMTckKxQUQV
	0c5CRzZLloITetTHDoOTnMc0R19PCp9SqA0N7DCJ9/nzxG1uL9vbMCKcA8vtbWEt
	XW/ZuZbq1KmUahXwqfT2Wn2LiR3EaVjpkSE59/f+yQsZy9/GVfwSfpkDa7J/wYiy
	hlRtNdnt6cG1kvR4vo1MtYSKrPrbg1/OvJ2RyMwNCv8HJrubq6z40olFSnbV1S4I
	JcvM41umbOMXiz6QotXsTScG2FCecvobRkHXhpJifVtAnt/CeYMgmC6ED0V9XHPv
	UjoFakznlHNhOop/WxbhWqqePQhNajc9kQX1T2TgZLmGrKOZcn8IkuBaJ0Us31e5
	u6uJ6A==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfuamm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 21:31:12 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38355b03cb8so10113013eec.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 13:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074272; x=1796679072; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
        b=VkIhyMADkEl5YCCAOJGTvYhb/yWOlZ3DBBVziQ+T+11oB/yl8BAYpw8ihhHdVnk4wv
         TXNKaqOw6fjZbV3zYnEe4kvU4GiUV/0zjmEKwffhcXXFt6bE08BBV+EYFd1yfiTGf4GE
         G1oFm25uokari0jKe6WeTlZrttr3kye8oSPOUBgwk8ja/Al//iHz785gZzB+AOr0sIf9
         W11ej4/Fn/b65/08lyWXG9EmHnAfT9Ixc9BUKuXvQryTMUKxEpS4RvQywewLUSbx0Qqq
         sAzLJ6QUmaDB0gkNdiS+y/6R21Gz2KlL6aM1lMMzv/NqW29PQJWDcb3fRtCwj4mPU8F7
         T3+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074272; x=1796679072;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NMfiLBWHBraD6d5t03iOIotkczUU94EzQsw9iHhouU=;
        b=Sur8Fj7a8+Ce4T/vKf0pk0VV/BIwTJGUB1Is44fx+Sd3bO8Q/ioIOoD5kJBt6Q+WUo
         P7MqZHOG4IS8WDQmwkT+eRmqAcf7b2o5sPUP6w/dv9CpDIkJDe0LM6sBuqOdvP1QkXle
         NeWV9t0njjiMSZll012lySoOy1tId2DUM9/QPymoZuq1q8RuFIqvoIJNGvlOoNseVPYN
         p1X7CbtHK57BZ7VnT3hZqO4rNJ7kBBRtRt+E9tZyLh9uYcP6AXFIS9ZBL1cpN2jSx1dY
         teGTrtkLzN/zLDtAIjR1KUjZyJF6EZ6q2WWuPnHlqafcNRTKcjpK/H8ahCvhQPFqYNs7
         yFQA==
X-Forwarded-Encrypted: i=1; AL+hErFF90trU+hgIFLaYj6/HDiCGjuFqJjHf1MwkppRJRol4RuXYW8ccRSq7FVObBSYi3TVBk2Z4a3dx6QR@vger.kernel.org
X-Gm-Message-State: APuU4Z9gOOrtgKHx7H8MAJka+LN3CMeXXU8hbYxrRQurb15r8HJytVAM
	X58vUy3wS106Cdy07uFC0cc7KoKCcJ6RsQOrj+nHn1vFGvcxWc8oL81eIufaWeehnLcFrFga2bd
	3i3m6Wze86bi8k52EDNFJCcnTH81bmpNbBdBTR5aASP0KmsgzZINeSddbdkBTgFFy
X-Gm-Gg: AZFdTZc8KDvzk4yMIMnTIO4LTo9egiqUiG5/qb8cNLsdsz48001knLF1FicLIRSwoU2
	kqA+CE+QOAvnHmk4XcLjHvLWq+a8wC7j9fawqHM83VeANZt/+QLFN6J+XSmujMAdr7JfUcpHddc
	OmreNAuGSMVegGsDGeD7Kp8DWygdgGyKmWsZ/aYKgaRiQUhQe5ppj+tA/eIk8dSIvtoQlzMYZW3
	ichpzhd/XHCK/CDu6DzpQJNgX3k1GKYR0aAjW1XSAuxtzwYa97c/YQlNpPzbh7dfBgrjIdgkQgW
	Toc2uIs0mkc6oUqqkV2w82KYCpMiwFj+tdarhCwe9+uWTdYqUB+Bz8do1n0bElge8Yix2jb2lur
	iBYBt7Q97G6j9OSpneDWxfXy1hk+C/zvksg43uiqmkhikORnjgzazCS+5Gpo+zItWpUrBqT9/DN
	cSbQzx+M6y
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr31511785eec.11.1796074271504;
        Mon, 30 Nov 2026 13:31:11 -0800 (PST)
X-Received: by 2002:a05:7301:d587:b0:381:d92e:ecab with SMTP id 5a478bee46e88-3856f25884emr31511744eec.11.1796074270773;
        Mon, 30 Nov 2026 13:31:10 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm128672289eec.11.2026.11.30.13.31.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:31:10 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 03:00:34 +0530
Subject: [PATCH v4 1/5] ASoC: dt-bindings: qcom,sm8250: add Shikra sound
 card compatibles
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
Message-Id: <20261201-shikra-machine-v4-1-5c7261806dae@oss.qualcomm.com>
References: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
In-Reply-To: <20261201-shikra-machine-v4-0-5c7261806dae@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796074259; l=1514;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=KSrSXEahZQMd224943c8LnPie0khXp4nfj+R+BunIW0=;
 b=nGR6D0byZmRk4NCv88bvVhg4vkZmj9LfddK1yo8u/J293OoSyxw7NJlpqxXGZ8fDeHmUJKbgb
 6O6ihM632wXC93J0lcx0rTDzO7jurxIFNzIRWrM/7sLw5BScdBoCqxq
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfX5Q7F3bddRAWZ
 iBnJQ5wQ6BYTLg39b830aTkNsRCz0QHTv4Bz+LC6tBjWJ/KqNlU/BtGsNEcaW1UP41FQ4pADyym
 Fbd8k1bfQ2Jsqdeo47VxLcrDPxvtf0s=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0deb20 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=IO9S6bmGf6N6HOI-BKEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: JmlLyBDViknczOrl8CtIW_ZjQQNgZqIJ
X-Proofpoint-GUID: JmlLyBDViknczOrl8CtIW_ZjQQNgZqIJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NiBTYWx0ZWRfXzgKuMTrVns/x
 BcrebB0h4b9XAbscNhZYBLRUNm7xvNy+QvzxsNNKP6u5FBhxCidG9DqMq8kb9IuVKpR+2Ux4fRe
 BYldGh60nbRqjEdsRyWMN7Z16ZToU1rzy6SlIzT5rxMNfik2Wv8fuTboNPtuarQm+eKqEcpvEQU
 fXfHAtK0zuEi7dRURGQHStPRa6gJUCSo6zPSNKRWpePEYMyOAe1fHI0WRWkceHgtyg2v0DcD95u
 52WSzBSVvG2kefWAbXc+anQM8Z4RZUtr1C0AbgQ7rBk6t4Qh4vjuEi10ePbK9f9dRBrFFRfROLb
 agJo3Oabyiqrn+kiQ8/bJPgwU1UbdZ3dCE1nlKhU3UJtmJ8MdrdDj7z5K/tn8ct7zHoVHOd8eS5
 R4RrjzIwoWBbX5stn0Gi7juQfya5l30l5gTdnljIpDJj/ZAGcQAELSRbLzM4I/fNkE50wy5+XCH
 Q5aTPzoAM1ISTahURzg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300086

From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Add Shikra sound-card compatible strings to the Qualcomm sound card
binding so DT can describe board-specific audio topologies:

- qcom,shikra-cqm-sndcard
- qcom,shikra-cqs-sndcard
- qcom,shikra-iqs-sndcard

Shikra EVK variants use different codec/interface combinations and DSP
processing paths. Describing these variants explicitly in DT allows the
machine driver to select the correct DAPM routes, controls, and clocking
behavior for each board.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Prasad Kumpatla<prasad.kumpatla@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index a890fa288a76..1dc164e2c73c 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -57,6 +57,9 @@ properties:
           - qcom,sc8280xp-sndcard
           - qcom,sdm660-sndcard
           - qcom,sdm845-sndcard
+          - qcom,shikra-cqm-sndcard
+          - qcom,shikra-cqs-sndcard
+          - qcom,shikra-iqs-sndcard
           - qcom,sm8250-sndcard
           - qcom,sm8450-sndcard
           - qcom,x1e80100-sndcard

-- 
2.34.1

