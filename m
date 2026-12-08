Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759893;
	b=n/cZ2o9Fe9bNuLTvHMBTzSw277A9jENe+ryyqnnojiV25tMwJZjUCWnIfLxwrTYKBa8e
	 8HRighmmlWaJLp/HxeqZTG6SuhST/nF90mtaO90bWEgE+a5zMDljPVAtKezXzPYoNI39P
	 209s8Yj3uDKMM8+MH828NIXujX5LPC+kTGz/dJHKsMX5i/IH8IKQi/J2yetzhzShP4ND7
	 2f2K1ySJQjeozUOKkpk9kWZlAInrXFJyO/vR0NXguD1QjL673pZ5A8V6iflLQSN6fRFtA
	 b+HhjsWB9LH38GwAmXs2wRjQJgc3inKd8tAlMPEqx883vue8RdHa3EOYy6Eutfc7yvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yrecNQz4gSY9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=;
	b=WrJsAenwagAt69fb/JgFnLKvrDj+OU76cFDqAtykO2NEL8a7Qv4K8Q1B2pNEcUXruZZb
	 Pt9ZD045pa6eqoxyg4b20fnZxWIJt8jJSfUojIWKkWU3MEPkq4l+yKfdJADnRUrWMoOto
	 dGcVkHTWBWS+mnbXDjOPyCP59hdWFHh8dybnf2EmMUXYC1erFRaFkxVIqodenX1udSZrY
	 BE12qGgUSiRvlS8vgPqch8e1vJLcmTkdhRphpTrQVAaMi21Viak0s5aeMlV3+Z1mjUdBq
	 925708qM5HjZJa2b9w9umWbDAKmF6+Hr9Kki5hiCjCjadaUrjW6Ngtv8WHTfE8//DtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5BTjDeb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmrL4I27;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57637606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 19:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57637606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=G5BTjDeb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jmrL4I27
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqPxR145323
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 19:58:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=yrecNQz4gSY
	9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=; b=G5BTjDebqnuP47Hb8nWD/in7YjM
	dM/FzsQF4DI4M0RzlI6Z/L9YRHYgf69kzoIFaS0PSoyQmlAW/JafIKMegshq3I/3
	j6nOPSjnBJP0zTjI/imb4iIcBK0x5c1ML6x6D4zj+EYo0pVD0WXpCbXvaVZIO20+
	06GFhfY/SU+MY4KV9s4qkWTswTfM9wzUsfZGqLbNJAr+h9B0xeZBRrgWzv/W1fdj
	3noASpsrxQWjYIKIImVCOZTpRQ2sygswjNKiRlj8wrWX8iWiiGK4CyNw0aQUxU4f
	GqGbnTz9P+bpmybCRLEP3Bf8DUJEleLSvu0r5Ji05kBjeeq31p0kQhIaueQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3nau41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 19:58:07 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso1875655ad.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 11:57:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796759816; x=1797364616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yrecNQz4gSY9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=;
        b=jmrL4I27NYMatmlQrFZRAEWiAFLuNBlXV3TuxhO6NWLmbiVUsij9R774mHBeIjCWza
         9iyViFevjpYYs1VWDt7OYpxTBiHfoF5Z5382m+89IaSdjJXdDCGCdLeTJH4NFp7A4Oww
         1+zpkciwMvy9pOioRPenEUXi0pDIcTtxRtRjhQwY+PXfeMH6Tu1YsOG0HZKxITBLTW2c
         3liZzgVJcGYVu+KDXMKY5oxx/i1Bhnqr7O4dHyIsaeomkKoVK9ZDjuibzlPR9FBy7F8/
         trTHG2ebzyf9CQ5iA9xkbjzdBdFZwWet9oa1dBxr8XgfRhvMIBUZkU594ALFUuOBmrid
         3ufA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759816; x=1797364616;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yrecNQz4gSY9Ql4W8QTJ2fA35r8PQ3RDEQLWLshM6+A=;
        b=Ws1O5HK9FTlQuI/82m7TcvqJNpgU9YDLAD15cbuP0VjFCDdoy1R3EMDWdUK2VVbSf4
         eEjfDmmwV5X8f60Dhb7XK26FN75I7R14/JbcVuwg0Im02Pj0zKGJ/Sf9LqJGuxwSrOUU
         yxsq9OaeXO/tfiqJhG/Ylq6XJ1oZPVFbQvyrLU/LLVJ1Y0vqaIuuyH6eIvFNQUjtTbSC
         0Y/PBFb8h+TQcTD9jM2o+2o6d5es3aybOknRXJkAGOsYZICvBYVs+UMXPAfRhj94sZcd
         t41glTY0OqM/4Yj9ReSp9ByR7bwpJ8E6c0lgJ/+tMEui4YaHhA3UJrbYBQBScktDeSIc
         9zEg==
X-Forwarded-Encrypted: i=1; AL+hErHfBYEummYuahz1lF80llsdbj7R+a4g6MEj0PofdUlYOEMBITA+h6XG1Ja/8uJNhbUc5adDcE4bLm4k@vger.kernel.org
X-Gm-Message-State: AB4q+uGT24D6G+vRGvHRRYGMQCNmSVqjdQ3aPuWWT5tmsWuQKle+qDaI
	V4On+iwxN22MIdyHG35ufnBswbmmypFAvMVUQRuyhhIAxeCdf14yGrZas//i5mOJOF/Aj6v5P2k
	fj4lKowXtBb0XdJnXYl+Eg59VzOLOfU+Iolr5E875EfEXMoVKTgGhZAWVGYuPs1XW
X-Gm-Gg: AZFdTZd4UbESgpJOWk35qEkUvsYkSDYZ/oDpsRw8TnzAABWx2mqd5dqI+EkSu9pfUgR
	7OYrinGgSodSJp6jhrav9ibzAInlniJ6ZLqgfwPP8BvdFeWkdYLsVPGIe1GmHsqZB1TzZ3iFeiW
	mT/x3auscbv6AXdT8Wk76ZpC8B+FFfOGpA1Kmqjp5wJNpFq2PEP5qiOnLisIxQmX+no4ggPRQGV
	au1y+1EwQPNQ1/poLU/TQ+kos/cl20v3Sy0iZ3PUptVLQHsGAPVZSha/WurIe+YLPAnUxkVKyJx
	WY+rL/WGuvR3gkvgNuJ3BeKJNd7kCck8H/eN1/I2/Vzc5BH7LwxLo9yTleRiBzwDsQsCkl4+Ga6
	ycaXBxFcDDCYFo3emhcJVBSWJ08BO2pszmxiv6xIl1NSS6WBWgfBFNRHU8j4z/zdkFywCn1RfQa
	3st4OQScG5HZBz1we8U6Wlae7PIG9a5VJcobFu9BugQ4rqpQqkvHN1SgI=
X-Received: by 2002:a17:902:e943:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f42c34ab0bmr3402695ad.2.1796759816168;
        Tue, 08 Dec 2026 11:56:56 -0800 (PST)
X-Received: by 2002:a17:902:e943:b0:2f1:8fcd:80d5 with SMTP id d9443c01a7336-2f42c34ab0bmr3402515ad.2.1796759815715;
        Tue, 08 Dec 2026 11:56:55 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3347a3sm1491925ad.1.2026.12.08.11.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:56:55 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2] dt-bindings: thermal: qcom-tsens: Document the Seca Temperature Sensor
Date: Wed,  9 Dec 2026 01:26:42 +0530
Message-ID: <20261208195642.929657-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179630525743.127483.4498258982260539674.b4-reply@b4>
References: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com> <179630525743.127483.4498258982260539674.b4-reply@b4>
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
X-Proofpoint-ORIG-GUID: ItAWuosDtknHIuR4sxx_CU9oizyeVs_w
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b18614f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=TL66iaURr4ayr_qNRisA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfX9PHR29V14PN6
 YO4c+YSwGiOk6AgZBTzG6+I9ffiQaYHmH5dsB4aqVdGEYNuN7XWWdvgT5W1KK/x8NJFupS4oG06
 bDiRwr6rT3sbrJQzhI9lk+9uxZjtMGo=
X-Proofpoint-GUID: ItAWuosDtknHIuR4sxx_CU9oizyeVs_w
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MiBTYWx0ZWRfX+Td8aKG0mVgk
 QP0Yg6+ZTSDtmPWTZnBY5DP0kLXsPLCGcxCQke0UAZ0QPSF7yOWiqL6vx3tfjYMgGM64Gtg4aFd
 bWfZVzeD0jdTh+sUNdRoAdrNnUrmcOSkp5vx8ckMDAFWCDypx8E0SroxMGkGPZhDRqV1Mg1EjRV
 AAXYyQZvcNHNQjLWmfm+Ok6x5TYZZv8dd60gHIhfghjkCZ+ger6MkqY4viRZS8uGx2j3a4Ojcze
 INz0bePjpFSo560m8kHUxCH1u08FFQsJRREds0QpabMfutBoFY9uCOUJ3pJMaNGN6oRjhRlbDwv
 IqiSmfD3A/wafzFAFmM2FC0CucjJUYXtLmCH1hsIX/PrfY0YdAjNy/UfA73TbiraL5zp4F40WXl
 OYe0navzGGKzF4XbIYoa8Avh/ETm/aAGxbQCMf/svldhA+jJl6KZ4UoYu34CgqpF/TziMIyVb2p
 6hu4scivGxUXxNM6IZw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080072

On Thu, Dec 03, 2026 at 02:40:57PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-02 17:45 +0530, Yadu M G wrote:
> > Seca is a Qualcomm automotive SoC.
> >
> > The Seca SoC device tree using this compatible will be posted
> > separately, once the bindings are in place.
>
> Same questions.

The SoC and board DTS using this compatible was posted the same day:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

Sorry, my note made it look like it would only come later.

Yadu
