Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399789;
	b=FHh9fY/6VGSJUP1Ae8Dqfi0fG3HC6MN9yPPvgFhct4XWheBcu1vXcd20wUqbRlkBHuTb
	 14osd/mbka2WuqngAKQ8xCP5bu6jpdlLLVqNr5oC2IsU76rmOKCoQuZrXbY07o9oDHkqY
	 b2Ak058bOgNYIrnXdHChKGL8YTdcghIIdWeAJHo7iniX3aIAQXPiX7zx2kBdxRHxqbIEx
	 saUWoiXdSMFwN1j/gN+UoxKP6JSe6pzuOPFXJsSojBiaMPR1z1da89T7rW6yfn2/ayujy
	 8/trJOioKEnDhUj3bHd4zzP6lf3w8NfG2M0MQr20SZbZKs906Kx0lq5sUukcx9gHPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
	b=KFjU+yKEHcSNCHkYMnuLACJBFyqbIw53rz6dUydoXyX68aCmms5QgeAC3HbnYN7ZwSgN
	 EX+Z3rlXqoMJeHG7udljHOR5VGaIr93AiD1QOARaLk/YkX9PhgMI8tY5HfTjafBkzTZkA
	 YAe+0DbmlowRbIsFwuz8oYqtez/yC6sT/XJkai9HxsAb8UUwZgoGLqnCYVnbX3/if4de4
	 CRkTlrqI5hf/X6f5JFd1yhyJiJ0qy+5G369t3WLpCXZ439DT7tayf5yMK2W8lwEwT81qW
	 FLxVYKRQ8QnygjxBCW5TvvyFk47/2Jvk+XM0kbtolLGbtQq0PSzbznD+ZN+W58af0uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WBKDWdbH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evNj1hoQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D27F606A680
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D27F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WBKDWdbH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=evNj1hoQ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bDRF2147776
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:43:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=; b=WBKDWdbH18IutWXt
	igRAflwrY+QPdemtrWmcxZontYbdbYtCuxqNijFCjxQc5uRuq6PbCVJdoo3GYtDf
	mnspIMzKYwjkFpLAp6I46s+KBdZFxQVRpXVS2u2jO+icw4Oep04Crc6VKplFaFT4
	tjDOMYn0PAeKI0AW6LKtoQ+q/D59GNqpBia9ywU1FW0T8yeto/pTtJP7jknUPEXE
	b1jcQFYjjTFbh3r4w+qTAPIcR1xfy8fhsxsiGpsUcfXJqFTc5R4BHiezp/sSPWzj
	yFk0o4KoLBaCP9AcPK5x29UQ9U6Nm05z6oum1DkzTnVKaRv7ApFncb+mfzLCov/9
	Y0jqIA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7s3vx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:43:08 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e0558afebeso1918133b3a.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 21:43:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797399787; x=1798004587; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=evNj1hoQ1rwmtYEMKid2YkYBSUwSxRNs2gJpT4FPpCJEwZY12BlM9w7cJUV2rjHMP+
         legfb8o44rLMPQmfnThEGNELPTpi/gZaMrWWbnQ5PxNRjQI+dlB71sqRw6cgv0jyOkmd
         jFa1fyQaP5a1t4qYVKZXQGU3biTDgKu9xGn8eNP24oUHPtPVRBITp7CquPjhV5OX9Qoi
         cA7vtaVP6aeQmWAGu3YxP63bzeZb4sGelwV0b2/Dwg+R4tW8hWL1WA75GfDsVf6bAjYY
         gk427PC1oa1xMygvIow+u2K9LIIIk3KDuLZIlq48mLU5QrjZrzrKfXsYwPxI3opZxBVu
         B9nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399787; x=1798004587;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtcUfnhP6SZg68aIdQj/e/aCYfg2aGb0F161dl6cwPE=;
        b=difHIlvs7YruucE/SllDwScCXPWg9Mvz+/DoWEYV4yYRXpiR36YtpN5KhG0FJZABRw
         H+lZ+s0vO9ZldaLWh89VShcZrj1SOKKLtWi+ZN470rkL36LafuBW68p11T4iDT7BaYM4
         YQMIBFYgr5t3IIanmVrqpX9++2G2SvuGNPoPfCXcROa53vl7Hbv7M8YqLM1SwMV+IpKg
         qmvudAZ9ksf8cyhhULh9kTFsDW/nr6ykBgaHR2NzEN6TQZqAOlod28YcSqc/deoji1at
         sKITrc+anIxLas1h5goU+4Rl/LFgPevK5AkMZBViUnkb8+Dq3CBDLer82Af45AqirCiw
         V+ew==
X-Gm-Message-State: AB4q+uEKKtHkVJMChgwa5/s3GbtHcGvoiVUOwGCQDFwDdNoBv2qucRam
	TpebvRQVP/P0I8o+K2X4Jn0/XJw3hjyH2cUioT6MARHGp1VsVFZqP9rVlQy7FQ5CbuemzCaoak1
	48P8AjopVcRH3YxLuS/M/mkDuWIg8k1O1yKrOspqlQMwWdN9SpMQ2/MByLkWUvZKA
X-Gm-Gg: AZFdTZcLHeqKHoz0d0i7JDmPYNXvDxFvn4/tslbqbHXbWC1nVA2P3yYkZLoMjvfcPIY
	frG1O+Pc66Flz9EyeVmt200sp1RwtE0fLeh43h8R4y9dW5Gwi16Qf1O/H9BjLiIWyerG4Qx50q5
	0oNKxBRYgHCzJiz0Yxn8Ur7763b8Tzu2qdjb1IOv85ZcbUdjYZ4bUr8jnhVfmpeVSBbevlUqcsa
	ZaEngNaFUC32wQVN/MLxMmrkBQfF4YBUxCR/g0usM4j9ULClNYS5JTTn6Cc9SH4aza6Wv3QUZNt
	ZZhk0PDv5o/ZOPFl7oz4IjMjzKTesNXeMnKojisfhWFzL0uaBTHzp7TKfVA4xXV51FFOA+ATw63
	CKjItQu0FicxPTH1454cnAJdm4SVtC+B/NBmOOIEdJhE7Gugbvv0BlHuQAdIn6fTsnwj0p9iDPs
	8+YJabcA8OqGcGqY4Q
X-Received: by 2002:a05:6a00:9aa:b0:8e2:8677:306d with SMTP id d2e1a72fcca58-8f0a2b63d92mr1155551b3a.31.1797399787342;
        Tue, 15 Dec 2026 21:43:07 -0800 (PST)
X-Received: by 2002:a05:6a00:9aa:b0:8e2:8677:306d with SMTP id d2e1a72fcca58-8f0a2b63d92mr1155526b3a.31.1797399786837;
        Tue, 15 Dec 2026 21:43:06 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm3924415b3a.35.2026.12.15.21.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:43:06 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:42:46 +0800
Subject: [PATCH v7 3/3] MAINTAINERS: add entry for Qualcomm EUI-48 MAC
 address nvmem layout driver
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
Message-Id: <20261216-nvmem-byte-mask-for-split-macaddr-v7-3-4dfa1b4e15d3@oss.qualcomm.com>
References: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
In-Reply-To: <20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        loic.poulain@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        mohd.anwar@oss.qualcomm.com
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797399772; l=928;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=/+JvHM6Wl8EeXm8roM3gQ/YnlkfwDbKHSPCteerji04=;
 b=26wI4eZ3lqReEIlBaL1UWeriHW+icTCvjQDiGMjaTinHVPLQBCJWF6iie8B1CxhJ78roQF1xU
 T0lzDbTzGtPA2VmStbbJTk/cSmfqy4f7SjkeU07G/JzpoLBOoXl1F+L
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfXxMBU0tG+3Dpu
 lt8OBm8oL11ktqnHaMSiFOYp1aSVGz/XEUFAV/t4+Gk0az8MN2jZO6W9f7jhAcAT6mHnhulg+Ad
 QB/IfHG9nvUuJ5PGiRCJmf8l3MgQbpJJe/FF0gocAHqAV42H341lwUw0lecH6t9ozbfwO1wQwqb
 ZoJd7A66h1FFOrRIoyItRSSrx1zIP9GG0S3PNhl42X0aV9Iow8NmFVa3EcA6sMCvT7Z3z7vJGr+
 wRAwhw+ybhTqMzLyBJFAx11L1A4eaHYO3yphsXUS/kv3Xg08cc66clwqn8LtV/wkocvXiYinGou
 Vy2hdze/gNM/TvUgGlpSsP3sW+f/Sgy0Dvoh/cjoiTYcsB7MsJahnt4O/yeYnEJvtvrZz/WOPfL
 05e3MocFymNeWxd3wJPErDOCqXFxJH90gu87lLaCxW8rUkDfwx+oLhenLOd0ChkGSm3H7y83nt7
 fbtnB6SBQMBNB7h4Phg==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2224ec cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qCPC6I2CVHPiZw1uUvgA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMiBTYWx0ZWRfX6PRUBZqyQyo5
 DMv5ntZ+FwaWvbFZ6KmZCJ6zoJTorzoqyGO6fsgtXmpbZGEdGXaBzr4sxF1t9rTtn3cVioQHRWY
 rzfD29Yj1BkZIrR17FtL+Mc8xOJwA3E=
X-Proofpoint-ORIG-GUID: M2ZzJg0_L2NuPxAo1nWooBbam7XDsm_V
X-Proofpoint-GUID: M2ZzJg0_L2NuPxAo1nWooBbam7XDsm_V
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160022

Add a MAINTAINERS entry for the new Qualcomm EUI-48 address nvmem layout
driver and its DT binding.

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
 MAINTAINERS | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index fe23913b1e43..f71b21a50762 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23041,6 +23041,12 @@ F:	Documentation/devicetree/bindings/net/qcom,ethqos.yaml
 F:	Documentation/devicetree/bindings/net/qcom,sa8255p-ethqos.yaml
 F:	drivers/net/ethernet/stmicro/stmmac/dwmac-qcom-ethqos.c
 
+QUALCOMM EUI-48 ADDRESS NVMEM LAYOUT DRIVER
+M:	Hongmei Xu <hongmei.xu@oss.qualcomm.com>
+S:	Maintained
+F:	Documentation/devicetree/bindings/nvmem/layouts/qcom,eui-48-addr.yaml
+F:	drivers/nvmem/layouts/qcom-eui48-addr.c
+
 QUALCOMM FASTRPC DRIVER
 M:	Srinivas Kandagatla <srini@kernel.org>
 R:	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>

-- 
2.34.1

