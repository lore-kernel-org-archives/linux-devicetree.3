Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564768;
	b=H9Oe94B2wxzcW80kU3a/+b1+MWxAWPGVN62G/fb+OeYpELJCup2xUYV2lODgAcS66L3d
	 mdw5zo+dBhSxcn3PUfJjqccbC9xWOm6Poh7dBhpnwuTwYbJXeOERq6JNpilZi5ye12rz5
	 Rh4Kb9AF4D4ox4b7CKNGAH0IgfDhb1sH1DxQnC+Ygr3FDHUlji9H7vzuIGtg+Px3Xgt3X
	 sHyxxeauUtaL0JbflxDsxBl6T0K9Q8aXg0ZjXoiVhawVxwR+ZLLiJzFNMho9kyq1g1dux
	 9N0O6g7HlF1XtZXNaCKCB1ajXgU94Sd0d1QBuqW1Q7F4q79e1IUWltAZDItrNnT+MaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eBrRRHNWgO0MWTWDeyJh1+LXbBUhiyAwBrmn6BTc0iQ=;
	b=bb+1GDndPEOKCK7rQ+viHTsKIlJ24w7Gz048gOpP9JEd64Ys2AbDiViC6l3i4ueEsCk2
	 VOp336pWXRo5SY+t0VXgqfcfpdsWb/i8HlBjDVf98oZhevYXQOWH393PZK90BAKgFNO7v
	 Js7SMQtxdWh4Boe9wfaDPWL1EgUt7GTY33b17ietLL9EdebWGvrwC9De3mtBh5CQzIkpD
	 53gwPINRRUVcdGjAUfslHLKrCHcXCOFy/QnrK7ZOhRxHn595Q7QqTfOejMnYKxAAJhar1
	 ZB6C4v6HEegd0TR5cSDW6uEeVMgfOhNuacVh2RWoTDTRfG9Hhh46fEF4locJ++X47EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BW181LIe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Heoy227s;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41663606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:32:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41663606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BW181LIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Heoy227s
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNttLd3032565
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:32:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=eBrRRHNWgO0MWTWDeyJh1+LX
	bBUhiyAwBrmn6BTc0iQ=; b=BW181LIeOs/Va9NAT/qdgdjJrESZD7Skk6X4Wx+o
	4imPA8K16BXO4c/A16mdyBv69+/XA/Z3dnZ4DGbNILe+WozV6pIli9tcH+NNTbDA
	MWODkyDpNuBHGPea9N02TXviktcrqM1M4zS4qu5uKpQFMmJhxtB9puZC1hNAc4oj
	2YEAzB0aW7EjRXi575hYFsEUjcgIQX/T10LZXWtLg5D5ywXpZfKg8KRmt8s6E1Ow
	Vc/ccwA/in/VM90Ai0hi6XrS78o73hzXvzDS+PaeHuqq6rUpzBQfEaIGDUV6BxTV
	10Jw0YCrlzdVD2u+gxzADUxPOuBnhXkvGbJ2+3VX2ChC3g==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvem5te-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:32:46 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38a7d1cfb4eso190623eec.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797564766; x=1798169566; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eBrRRHNWgO0MWTWDeyJh1+LXbBUhiyAwBrmn6BTc0iQ=;
        b=Heoy227sbfLcd9zrK8PKHFn9O7DWMafj1rmJUT7KzZ1SFPYspQeyeAZ/ENnbt8IFKV
         t/O+AkJ0UAq0Arh+H3/qyFseGefWyTC6DItkW2uqM8H6RYBkiMGZCsuIqvtsN2ASX/1V
         Rcf8ulQrmev/3UHoVZQdERW5c86XZHYN+Ho0DlKpq70PVb9tij7e62408HSoqzncb5Iz
         XcwLLccZCSmQ8ykQfXytySEONBbrStr2pgBjrYAd7WLfd9Rvz5CtX/NBR+wStfkizTZ0
         RMSpJxXouo1ZedKUm9kmBjcUpPAguCzewgWZkGuuoOamyRQJ+kKsASklfsVKfOO7CzvQ
         /rsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564766; x=1798169566;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBrRRHNWgO0MWTWDeyJh1+LXbBUhiyAwBrmn6BTc0iQ=;
        b=wWUkmxWUjP53BYjfVd5pRcBvoM20nWKZKhtaqDDd50woDZZ+djqmsGeF6LMZ5TR64K
         IydvHeFxgZ0TkC/BgDuxtDFD4pIAcaHsYg5v1kPMiYceE+LwCrwSjyCFTkrPGGCXwY6L
         g+/tbxBcO/WAJDG+x5J6SsuM6zGnyw5/ntI0bbnw0wgaL0HCvwUhgOQ9UJXDcnm/9vWT
         7QzlPLYWPjxX+9pN7x6wlMvN4JhMpFuo3IG33wHxmtS3zQCHkgsvoBfIJTOvs08aMBuz
         9WF+Sfm1LqMWgPUz75tEGpi0ZzEIQp2JLvoDsZVqEk+ys/ANsOtTJ+x7pXAMLDh7UN0u
         9aiw==
X-Forwarded-Encrypted: i=1; AL+hErElyvJ2SD94Gpy9zBhH0p1ii7Z5qrhsxYIOfx7TPgpGaGrRksa8qZmL5X04Qzp2WX9e6DVqfEDKmA2k@vger.kernel.org
X-Gm-Message-State: AB4q+uHmaDkcAgN9qBRXYd5YbnQY6goNwDUgw3gd+ae9S7vbnxH6itsr
	SZa1UYTxvxhj3LZnMrmQjrjSoiuTrFmsSGoEwENJBQHJIfs0OFio1FnhgaPCnto8EdQ1Ce4Qgkq
	3Ii9unoHkiGaDjVCUO4uWH0yIJkk/gYcV0gj8xuNhspQeR3UTFKp8XPoem1QedE/tFSyK69z6
X-Gm-Gg: AZFdTZeu5KYgTfT4Hf0o2EB6Kyp32WQ9/KQZJ+kElZz4d+O315nVaPaMuPWO+uPABQV
	Q8H0iRTMFGoHIDffo9/gT2CrAqWuEbkAMqu2VM1q6ezPryG6gkL9DNr46/OLZvfyanL5LXEy/5C
	yWx6w93iQdzYd7QDis+YVUObKiFIQBlLMnHMvmfNi0OMHnno2/YfKyfCjbz0Fu/jycokG9coNR3
	Ehn7mtPS+6PnWCPzKn6kZAYS5ghXuV7xvL0OsADV4SsSHPdNaREicYC0osbYclnW1Sr2Jmkzcg+
	AevLcepzR61CeZa2zAGmX8lctAP1ukz4iVelQRlVNY2S8JaVaWcorFggtis+F/zCkdh54A4H9t8
	pTwPnHivAHL1qxZVBYn4Ky1t1qzDn/ePl1ULHA/7XQ9EzluXLziaOs6eY62oHRIockPB/T+poXE
	xuj2IglVVSmps+EVwP/o4WTJY5Xw==
X-Received: by 2002:a05:7300:501:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a7267d048mr6330270eec.15.1797564765659;
        Thu, 17 Dec 2026 19:32:45 -0800 (PST)
X-Received: by 2002:a05:7300:501:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38a7267d048mr6330239eec.15.1797564765082;
        Thu, 17 Dec 2026 19:32:45 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a414b0710sm23817463eec.0.2026.12.17.19.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:32:44 -0800 (PST)
Date: Fri, 18 Dec 2026 11:32:38 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: nord: describe the PDP SCMI shmem as
 mmio-sram
Message-ID: <aySpVuBnxz2I5wl9@QCOM-aGQu4IUr3Y>
References: <20261216-nord-pdp-sram-v1-1-226a9bf15e1a@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216-nord-pdp-sram-v1-1-226a9bf15e1a@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfXyRjLmIkreNeB
 7vsaOCZKOzLEnqylURcUar8/6KQBu7Is7AUdUb7SLlJ2kKdlfJY8P7PWcXV+76EeUna2fiXzDP8
 WwpIXAhxoemO9WFZYhYBcA+lM/PUTMI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMyBTYWx0ZWRfX7e7VtUtr75zF
 2QniadGc+UoxT0wNYpJCa8IK6+h6FetpONlRyLD4zc0Z1fENbK51l+XOWGnsS7P7LKY8UFojL13
 9QPc9Ab01D8MMcX89km/zVbVk3pW2noJ3tSdxhG7shbUTZnFG4rYS31QEJsCwARzt4Xu2FChf+8
 iaCT3gpjZGFOMfaLbJo52S3DZmByI00IKzHDQoYsl0LGSkEw+FhyW28/ZgQkujxDMIzDpkVSDoT
 hTYhATFTMXNuNZY9FttkuCxQsDAdMrp7qOxgl/+Vx7GoqkoGgoFMyplcS/039QqrcKJLB4I1Vl+
 XSLxAOE1+fSX7tEKkdfoLZYOib5RQbaGw0gJH7iJ033nMr4aI0cIDtSUDf9khQQ+zyhpXVraQEX
 L3nj/XVTxKlBxXj/JlH7efHdSAUmMzPQpvHatMQWLw6wLJQniK1tJEJ3Fk+oWF/EMz6OSjgQfv1
 R1RFgujfnHbb3uRZTdg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b24a95e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ievdf0Z0iK25GbeSf9AA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: ZK-lA0k7htUEUm6mcvWKCdo5G5U7OoOQ
X-Proofpoint-ORIG-GUID: ZK-lA0k7htUEUm6mcvWKCdo5G5U7OoOQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180013

On Wed, Dec 16, 2026 at 03:04:36PM +0100, Bartosz Golaszewski wrote:
> The kernel only reserves the range from the first entry of the reg
> property in a reserved memory node, so the second part of the PDP region
> ends up as System RAM.
> 
> The 0x80 byte shmem nodes also leave sub-page holes in the 0x87608000
> page that memblock still considers free while the linear map rounds them
> away.
> 
> Reserve the whole PDP region as a single no-map node and describe the
> SCMI shared memory channels as sections of an mmio-sram node.
> 
> Reported-by: sashiko-bot@kernel.org
> Closes: https://lore.kernel.org/all/sashiko-outbox-268742@kernel.org/
> Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Verified that cpufreq still works with the change on RRD, so:

Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
