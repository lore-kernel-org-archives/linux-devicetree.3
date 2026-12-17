Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514966;
	b=rc6ilaXrYJgNLjR2NzYj5Jfa6vszwPqkDhbKzIv3eBKyM3ouVmp6bPSDkrfEkQPVyUE+
	 6wqLAgb24GfGoDNUJkm0/wT+iwjrrUubuolxR8qyC3ii6MM1xD1YEBOPNMqB8XhGG+XgF
	 mxlMmK29r6M4Fyd8uDReenrsTkWOrv+2xLgWc0jTNpoWva/EYIQLgSXsobU1rdKIstuLT
	 Vhxzl+DtVg6CZnDCnnLcEi/84ATAAzqgeIF7cM/sgVouknOuDD+EkkF97/rGrMMlzVnHo
	 UlqxMz9PLj91hND9oypX7FAmFLcr/2y+SPdgUH+bQKMP1K/0uWd4T4Bb1hDasI2Pihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514966;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
	b=Tjb88tPC2MwJ1QdsZ/3QTztq9lxVmqXjIG7mWAidy5v9GBOQQYM8wNzWRW0f4Xc8RT1B
	 9ydNf/gcpnhkvzBwAPIlVUruLeU52Tp5phQ45KkN4/l/7QYT9E8R0nCIT0+YNzbwm2kiV
	 0KBNLrxA8UINChCLcuNRB+TYS0kchldUSYn85QrowTfoezZ75lf7kFy8mhG+l3zZzWsPf
	 deys7RjdFB3VQ4vWKb6Cv7zlUeHDEfQDIEkUY+OQZpyMYj8V3l6/7vKk0v3fxf+lExRaJ
	 XZo1cf845aT73O1HT450/Ryz3K8PQqZ7C1TGACMDP5sgucDnTRARxCogunIqD6IWXgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmSvJOAR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6JEMGz9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8FB60A2602
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8FB60A2602
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmSvJOAR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f6JEMGz9
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQXck3289464
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=RxMFFpDzQD70AQmAjgMJhxvh
	m1ruQgREkw3LCeaZxl0=; b=lmSvJOAR++2MWXqzIdxkSGKgyura/it3xv2VXKAw
	TmxCygyGunPPrWcn0IFfMa2pVPnj4FdmVm+rc4DUqmLDt6orOUBoILP5c6xMewXX
	Tjxe+ULbct2FMmWeF9FcI0Ul7G2xmyesL03gUT449IrW3CdsZM9IatmTyGAt6jpr
	PcgxMLUBT/e3/UWz16hvbatZfkMfmMQ6QoJKI6izpumq+zyAqCmTecdS1IKpjYe2
	aD7EpVBh04ubQ8FMZd7XXnLo6R2nO2DLzleBSxR5/S40EzI5gfXpZq1qrSQIzt02
	7wb39dFIXJjvlCrdt8m2s0dmPYFQD2kT4iQCr5/+srLKIg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yhefa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 13:42:36 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a1840dc0f2so83438241.2
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 05:42:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797514955; x=1798119755; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
        b=f6JEMGz9GG1eGmKzLTTnFv4VtZJgi8B+XH7AFG4pWt9+yDcN1qsgrG1KoTMfOKh6pw
         IBlnJjxZmmqPS7EKCgrxREUOIXx9iv4WUtmxV2u6LzcgGWHsCFj7rVpMxg11LFtsJyFR
         zqNvEa4jqfJ+d0sR+/LJoT/0FBiFaMOKHQQO6lxeLJjfxBv+qVsBvoEWgLFaHHqWCD2a
         SOZVGgRvH63EmqwJKcvC4byme+bN8NJRIjUZbOH9qQxG1AQhNnpgiFMQNDx7PaSeOd5g
         oa/10cch6ypc3QevjYcY4C1cKMM8PUYrF5nsjPvQwlQ91POBz60y8yXrPBiRCrxnk9R9
         1qsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514955; x=1798119755;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxMFFpDzQD70AQmAjgMJhxvhm1ruQgREkw3LCeaZxl0=;
        b=E4MlSozcG6/bqxi8cWsHwHsNi0ErCtCak6QFhcPPl9mM9Eyr/1xv57Ug/jcI9qIItJ
         Q2M1Tirr3j9DiCZI1hJew+0YBrxi3joYwZRYCl5K8FyEOfQThSntRauUfTBhPcFEbXR9
         VG+2inKcBKvmxkyvDCmUy91bEOAU3otQgm/kVj20Cg/rEWNukh7hKlAkc6Kvy5anqQL9
         0Y2vi2vbSXMknJfHQkmcWaF3m8Skm54OtgA255B/aMDM6WWTV2SU0N/a8qi+1TQ503Ee
         qC03Y1OcGX5Q1foN43iEk/sN5hmoF3qrC5xSbt6FE6Mekgd4OQStB2/Jv4vuekBa9s4X
         x9pg==
X-Forwarded-Encrypted: i=1; AL+hErHmUgi0HlWy4QkfzeuCxNIRoySTdcNfZRftN6wSTMQfFkcyd5L2jaPBbblGBgEp5bentWYNoAgFumSu@vger.kernel.org
X-Gm-Message-State: AB4q+uERtIdMpYDhpxQm4fj2ZbVQV9CFQ+Q4lrK2h1DJei5qYpNwzQQl
	QfnMqMo1KIJLmjmcduTEfxBpC9YVc3e4gyxcSCwvru8tsDHaTDr1haj/GGMQ/ca5OPlIKpOg+Lz
	c8EaiKWd5tqHY8s7/goqC7Ow9UoWRQXWIT3wPcCjR3mjINOAgK4oPTjvfGZUhPGVC
X-Gm-Gg: AZFdTZezgHGwbsHW2laYDD7fiAikqPLBEzPABu69uk6LqZpHNXkgBDG7iXD4jBnccTI
	b9w1qi4MJWZrzdsaWCACbNVh00AQ82PLaPdiSHfOFcLbNv9Fdoe1/LEjVLOo2/RhX8YQ7ZJaacO
	9hgXetAoX/J56KAykodCUsCrZWqXbqbvmw+yRQ5CNvkHcheRd9+cXGwUMSUY8E+5Ulc0AIFdM7M
	mJgICzXbghYmUnzeZFrJ/08OIKWs2CZn+RVH3aJk5GXrzx/zNqy3A1v/soCPY7O3hpXjVFRito6
	NKTbxs/GLgk4RSeE5f0wTZkWmjh8pyn/HB7oxQPgIL3XVDSvk+3CnPGdiEET38oXYdfxzhg6QSd
	NdHVbWo+j3sIMl+Z7iKn3LVY1MF9Yn+WetHg0MzjOmkEsGUubj6GgWdrmDT3B+8v6BG0LWPXnyw
	dz
X-Received: by 2002:a05:6102:5689:b0:7d2:d194:3dd7 with SMTP id ada2fe7eead31-7dd6c348e17mr466729137.36.1797514954967;
        Thu, 17 Dec 2026 05:42:34 -0800 (PST)
X-Received: by 2002:a05:6102:5689:b0:7d2:d194:3dd7 with SMTP id ada2fe7eead31-7dd6c348e17mr466708137.36.1797514954337;
        Thu, 17 Dec 2026 05:42:34 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm291146985e9.4.2026.12.17.05.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:42:33 -0800 (PST)
Date: Thu, 17 Dec 2026 15:42:31 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 04/12] clk: qcom: dispcc0/1-nord: Add support for Seca
Message-ID: <homkktwonlrmrqmdqxznvnbrlptobpdlgrcluy4pcm6dlyqyw5@b5st6ae5rtut>
References: <20261217-seca_clocks-v1-0-9ecfc2684fc9@oss.qualcomm.com>
 <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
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
In-Reply-To: <20261217-seca_clocks-v1-4-9ecfc2684fc9@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b23e6cc cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ED2ItMzxKs9l_-SZtz0A:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfXx4WUicGwGL45
 BupOYRMCuTyM14PaPraTXIqRrjt4ppCtbj5Od0ByUJ/0u9ejctoZGTJb8ySG/VljpF5catpKV6i
 4qAgbXS4ghNbaHMaEaCUCLeufPcGk1Y=
X-Proofpoint-ORIG-GUID: 8SWkYbYzGZgq7l17hK2gBN53EFftDlhK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NCBTYWx0ZWRfX/r5kw6KRyUnn
 JYwJeRlwwDW4jZRkx+KeDPRuk0V1tuCa5OsqU+uRnXMAU6FngtCxl/h030cBKPdGe6kEHVzqOf+
 ojHiWBxsvaqGLvvF2Em0R2zTvIN2RRz2+ha9ppLX6axaagRru2+/dzDTMFGB6rokCBwwLmOF5R7
 9fXIWb4JSu2Nv816Lin6WVr5pxpYJqTzA6OKwpWrXb8YklkKD/Z7QwUVmzmD1h2hpWcknCpiIl5
 ZaGyPiKMvG8MBudWUAODTMNOrLhLLQeLvXZD6LDjtQv9GJ2kdlhNTXzOKTlY9OILAdQLwvJ0/PN
 wd7GCgxuYdHV27tQF2TH4euamXoNFV9Wj/KZp9CWlje3l52J3we9lhES0cIy3sQP61Evkb3Zqe0
 M7srUk6r0srZVfiMp/ZtNncLbfu3/u5Ys9T3TW3SyXDPmbzz8T5+nSpsawnNoBuJ+JciD351hJ0
 nrLbAgqW9BS/d7wx14g==
X-Proofpoint-GUID: 8SWkYbYzGZgq7l17hK2gBN53EFftDlhK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170054

On 26-12-17 09:26:06, Taniya Das wrote:
> The Seca SoC carries the same two display clock controllers as Qualcomm
> Nord, with an identical register layout and clock topology. Reuse the Nord
> display clock controller drivers for Seca by adding the Seca
> compatibles to their match tables, and extend the Kconfig help text to
> mention Seca.
> 
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
