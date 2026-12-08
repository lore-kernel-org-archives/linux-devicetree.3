Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740976;
	b=QQP9BtnGJp9DyVpMaDWADAzjnC7dnAJ7x8oFHgs38v1wg26HUqwM4/er0nUfRn6Lij7U
	 irLNvncwd3VVBdX0AH7OeKo6IeWIXBJFvTIQQt5qzQ1Ok//VbRSe4CRJTUjLWS/z/0fhR
	 kXciI1DwGzhlqqxz3VeAPaA1GAbem4PIVI3UXfl9d0/yrWvV9mxvwxyXoA+MBIrZPzZej
	 rntCPF2MFI01FpX/Ofq1t7vAuIaNcDC8jWMbf8wUr7KvCXcsJKtNxp9yGY8WE9GKKOn0R
	 zxex9A9fRmkrD2dqdi4/EcYN0U0qq1kDefT27YSIdoZ59t52rnkEFI87RDqlF/6dWtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740976;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
	b=k0eh2WMfnrrQadlDN2KqVRQDLZ/gj/GZ7mZoF5BPaI6hctnmkSOaP7oIctzsdoZSHoi7
	 Kn+ax0XE4wlIpqEbrvgtAEXEJrvD4JABV9Ijz1VwO5/W3wTIyMXk158EC0BFkreDfmr+B
	 rjaS2p3W9a4jT9ktFdAKB9goL5NoRJFA5mfJq08eFcz2v3IGHR84ScRIMQXzwzt4d/oYg
	 G78yns6LhSgEKXn4Cl43lyDxeLhLZvqH44BYeCF9GK5aMS7Qla9LsYS64eW4glZ5SUhLE
	 eIigoC+N4WjKV9iyZeKu6wGEsdXxTDVfJPEDg8Hi4nDgU+37clyJaaqsgEXmFdSgqEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pi5ovCFj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UjnCSw9T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455C4606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455C4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pi5ovCFj;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UjnCSw9T
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB4Wm884381
	for <devicetree@vger.kernel.org>; Tue, 8 Dec 2026 14:42:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=; b=pi5ovCFjUsHQVLJ1
	lNuzuOMlV1KSN0dA2usWUkTS8Ygs+PKrJ2JVJKTTU4TYvVF5kEpmFEWQAQrJbat3
	NBegCDkz7sVRHJ2cOtYp7aplQ97rWntPt8/GWbVHrrS5p/3MvKmsp3Ix0Mr5Gcbn
	SA9q14wFPRN4/i5yqjvLWts4QPX9tvewUmZ79U93fswFoAQmR/DC9G6dwCvKM1xt
	TCX1DGV1f4tbnJvwpR7QTNuFhhsdSPW9m5QoWkSxBatrRy7Effi4Vi6IAhr0hfpi
	C49r2a5+Lg6Ww1B9qMHqXQc+3qhnEhG7+4SZ1Vpxll5+KlSJJKmJsrPj+a5N9mU2
	TfDdsQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yha3c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 14:42:55 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210ad74fdeso423186d6.0
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 06:42:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796740974; x=1797345774; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
        b=UjnCSw9TEVUHXyvVlP7Ogboj7GfvMCNZ9eWVKeIwn4GpvcBLD7Ztu+i4kv+wC++oeL
         /7f6qqOWnbq8N/WcI/UubBcXrUdB71/i7bUMTiA2wgkzfQ38qjqlNQGuLVeKbmql+5G/
         TYLIqVvbBQGrua2lKrcXiQn/Dm8gTP5Cl6zPrnoTu3LZaqgdD9gYHFGm9DH5k0eimwcL
         4qdEv0OWpSNEoElXRcn95hS9gFSmezfwIAFB9t/ugIuldpqMW33dK/+Z7WGd/GUAGaV0
         SpZDM8QeUs+BrtAMzVRGaCgG/EeuXODM7J/x9qMN9xE9leHGKa5DeG21AH+QYjQg9Su8
         V+YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796740974; x=1797345774;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2GZCQpFakJcajN3xeKcQugfPDfOAmw0zxlpUKXR3k30=;
        b=YTBorVKV3T5v7sXpD6VXhi2UROdVPvdI6gtrPGIDMmhlDsr0ZZ5I+OvX/9gGyKHPhM
         uuHpWG7u+bvbbLWSrhpLSsgVpydYXyvCY+hJ8Qo+nxKSOh5rrsYOCr1sbGzWLeQs/hWK
         vE5iu4o7HHTQg/O0JHHZOyVSJaKLB30B7XwXNF9n1b0D/mIXoOyIBA8U9S54sy80++9c
         f2TzljsAkInNhl59kBicC7oukYKLC+UsAnstFG4OQCnUiQk/9JMCeqasBs2DACuqsPm/
         bszyIio/WfNJ2+uPFqZLj0npdyZxlTKHaFy9PmyoFMNZm+A8+OCeHTnXctlPqmkHu9q/
         7mbQ==
X-Forwarded-Encrypted: i=1; AL+hErFVlfmB+6ovUEN7lnm3wQ93p4f993PA4MiAMusFeLNR2DaLcrFj2GbHW7aSGU8vQYZvay3iabX+TUxN@vger.kernel.org
X-Gm-Message-State: APuU4Z9Kf/hB8XTmRH6o/HzMYgfH1fEuyhWWq7HnmJtMZd0ECFniEIT5
	LXEDG7Xj3j/hYQwqp6z+bYf+B26OgWAcbIujBywIav87XRdaSKarZnnqEmwso90kPDu1PUxlhc8
	MlWWj+tZsAYoC+HcBJKET0YCGEyarrgl2mJGFJH9B5GsqTSHmbVFO44DJm3rx45mu7IJ8dh3B
X-Gm-Gg: AZFdTZcRNB4U8CH15KBpPHiTgtqO0dQ6HzOIGPe9yPhRZw3lt/PukXet1frhEjtWed9
	jxR2gh6hlNX/mj9HP2Qtlijgk8mmTC1BelvbTjWBtd8MIO9GBz8Cl4tGV9rYVXpUTiMBD4Vd0Js
	SzFyvTqU8rIrKH405noM0NjW+iTrUg/Y4ZAiRZnwWjSKDhnzx9mDLY7duVEw52jyiH1TTveODBw
	q3J+4TnCUdGGheiH9AI8ruaLP/wpTJjGxpU+Wb6KrplGvIRyl6dkoEK2W+ZjWHdeGcVyVJV1VOh
	os577cap97/ksB+c1rFFyubTYs7roJm08NeiAWy6rtc++j7XjCJ2aUJ+DMjCgTlObw15FkCjzI9
	W3pPB9X2DctdKurDt9bF60VwFXewuFWOVcknJk57MPg4sNX6ewVOxnf2RkktuYhqVluTDhWDsG5
	F4QI8SHT2EPFgWyTTXepp8E5eoM792zq1zhisXt2nvC5cJb3p9Us1XC2/tCi1BoQ==
X-Received: by 2002:a05:620a:4889:b0:93c:a191:88fe with SMTP id af79cd13be357-94a82690380mr1944583985a.8.1796740974194;
        Tue, 08 Dec 2026 06:42:54 -0800 (PST)
X-Received: by 2002:a05:6122:431a:b0:5e9:731b:84f3 with SMTP id 71dfb90a1353d-5f01cfae391mr11411232e0c.12.1796740590599;
        Tue, 08 Dec 2026 06:36:30 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b07dsm30975287f8f.30.2026.12.08.06.36.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:36:28 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Julius Bairaktaris <julius@bairaktaris.de>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: pinctrl: qcom,ipq6018: correct the function list
Date: Tue,  8 Dec 2026 15:36:27 +0100
Message-ID: <179674058505.49565.12927739842944283045.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129175957.2591505-1-julius@bairaktaris.de>
References: <20261129175957.2591505-1-julius@bairaktaris.de>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA1MSBTYWx0ZWRfX3SNuYkyVSkgX
 enq5luGXZYrRw7We/38MEPMemohGtyKVkrFHdfvle+Ahp1NZbrxYnSljb19GvwuNPaYfZRnYqaW
 yEqxkuZT0sRWBTCK8kA1SnZHjuaSzS3GknUCnMn0asJqpKBSYOduau6ZIVYwWuG9VyRDYlDZkKY
 Ui4TVwkLfH9pbeqoE3H5sWsG3O3DIA0e4F+30YRwxxkLwbv2r23i4zjV7XgzjVCYU6AoJhQNP3o
 yue23AvpjjZNecoDnTAYDljcjSExJOa7Of/8yEQhlRNpU3h2B3HWwBihMvfgj0Q3icgFDFvzdBe
 lUkEriEa2QCHVFeIgDX6sPIlXbSVJkfgC1MxA7GTlipLxPqylV7c37FuA6q746ySewQqmT41wSN
 gpnE9UR3a8f17CpcjjowUocat2g9hYYgXz47U8zp76pA6X2oybLLZAZ/v28+uuupRhHHDMWl+zb
 fRTTZMk4KSu+1JmhfXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA1MSBTYWx0ZWRfX2Ui/I/TruiO3
 Q7k8K6WS9gtncIrz1QBmJ5RUXBpaVDrNtamehWeKIkeVtUFhRBzmVYpXjBCXaDn9QyK+JK2qMgX
 zuw5dmKmx80MEqX0xwzpzTMj5zt2UU0=
X-Proofpoint-GUID: U5xbeoTuHCjsAUetgp8hm3PBylPvZoSY
X-Proofpoint-ORIG-GUID: U5xbeoTuHCjsAUetgp8hm3PBylPvZoSY
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b18176f cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=RKUSohFmc1ruLMJGSaIA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080051


On Sun, 29 Nov 2026 18:59:57 +0100, Julius Bairaktaris wrote:
> The function enum of the IPQ6018 TLMM does not match the functions of
> pinctrl-ipq6018.c, which have not changed since the driver was added.
> 83 of the driver's 122 functions are missing, among them mdc, mdio, the
> pwm, mac, pcie0 and audio functions and blsp3_uart to blsp5_uart, the
> eight qdss_cti_trig_* functions are spelled qdss_ctitrig_*, and 91 of
> the listed names, such as cam_mclk0 and gsm0_tx0, are not functions of
> the driver. A board that muxes its MDIO, PWM or PCIe wake pins fails
> dtbs_check although the driver accepts the node.
> 
> [...]

Applied, thanks!

[1/1] dt-bindings: pinctrl: qcom,ipq6018: correct the function list
      https://git.kernel.org/brgl/c/fc34af9c3fe33985169ef7ee6cc46b6c2e6a5c7a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
