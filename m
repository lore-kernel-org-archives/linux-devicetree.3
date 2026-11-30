Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038484;
	b=v4HcccavGKve23BynqgNO0fhtYg5JJUNFZwA9X4efHIWQOBI5kMooI6AAARq5rSr+61z
	 ExugZQQjQFU4NG9UspGbOgIFfmllMV1mx65KDEbp7fNbZIs4Nax6IvXKJZ9qflb2oGCa5
	 NCMMeVEh49lQLTTKmqqutyZ9JP6Pj5gNYeiBcvhQf/p6KUUKHrV17WCDBmddoB2MA6t07
	 vWwLkoyWOWgLx2Tu1s+dV+NtLBvZj5DJ6v9ar2yYGSIkd2qwujBISCCIoCcyPCvDYZYhN
	 pIzb718vbRefnRPxM1ML+6FAgTXlJDfte9GWp6lb3lGSPoisg62koTehAvy9yrT1mng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038484;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
	b=IbCZnuaoJWEFlchaI614Fi6WKMjwA4AaYTidY+DwTGtiaLtUgQpZohKe+SxdzH7eaa+Z
	 aAcz1/FPpH43kfn7QRKQ//elA+5YhkL8Rng5Z7Q3QsIOz321TfJGFSVEzaxl2sEhxFHgX
	 ccO57sK2vUQG9EzLb7zLasmg2E6mi1kPlCEX5/vpBTYDAYgbSkfusnMDYJdQBLBZ6XIKf
	 T9n5582ysBz5mid2zxVbs3kqBEk0lDlK9czSEzJhaimtG4bbWk/InvnqHvJqdlpOPB0L2
	 28jNvGm4KIB8Ik2rduhzxw1C6tAfo1wZXuGorCDAgN5ecXF1ECF2qHSp9flVhJ7aWlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hFu4Bfyd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBILEIxh;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEB7606A32C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEB7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hFu4Bfyd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kBILEIxh
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UsHd576012
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:34:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=; b=hFu4Bfyd6xOHg/Db
	zxfv7rdhPZeDo0OuJdhGeGg72QwNgsg4LlKNk0G1s4oNxi5pLVMj2Z7gW0CZ8Nbm
	TOEb5YGFp53ItosHgcVgD0fCYi1uJh5rwXNvC2tn14I+V7SAHWhq5pepzeukARWa
	OkJFt+0xwF9eBDyYNn98yMTYAZA0eNwn33N07uGAV9RC6RWTdy5yE12C+tZQCBbf
	yDruSaZ38SD6cbBJV5v3y9jgl2zRDXXb21lyn1H3HYKYyVarv69ePjfSDDYVPBiL
	nb9Fq6I4Jc/H4qZQq0nRkkBKb7YhMe61kHzow5dF/fp37blVNkWkG92R8fggV2uB
	HEX0/A==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrh1dk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 11:34:43 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5edc82ecc78so444122e0c.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 03:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038482; x=1796643282; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
        b=kBILEIxhJFOYl8n1yFo0+Y0mbEZKiyj4WWdk90gOK6KKEimsJLiL1asEhwlK9Kfwtz
         A9PtPbVpkRfF6rh3Xbqw8n5p3P62boSFc36ReeYBOSmCjxa5hV9wh3Xmu/eG/NoO3CbK
         3g+19sV7WKIrwnclBZnzpFpxF60qmZJ/pcYcaegH1zaXEjkrRDB/ZfdbP7JZft5uNja5
         T/CVGJOMUnNyWCJnkBzk0MCQR2SquUEJsIVkfl8nLXwZOFjlFXma3yV229FbNEyLyc4z
         xf1sea1IaJUye0SkWwe+SmsqLQA3R3Ww2j0y2AgNVrtuSOPm5ZHkd1uXa4ehcNFedtqy
         hJDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038482; x=1796643282;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BmW9t6NAwuGfiDemEeza4RbC1CJJ6mjEv73qp6cZdqI=;
        b=oo5sgqxlzyjSVUzLQq0Nakc1JqE/y1ttGGQhsv/9j54A7Y4T2KQ9VEE3oleWIhAQbd
         p5zWIhrLEv65IBcb2MdkIRiIuEhJSz/mhsdyRREeS4YSmIReKz498aTLfcXm4L/P3HE9
         4LG51Vn9IE94Zz1/o9N2tlcz5EJ8UmUcW3JaDT4F17A5uxrFmDNk7ppthGXklVNZJFfA
         qwrPIxaufFmNrC3HPSC2QCu4VLWTEvt/oCdJ3UWti+cpRtr2+gotDJNgP9NvMWnBcbER
         6jjTwsub+Jc6slIjykv5EY2q3Dh0SeoeyR0bTBMQwymCkWH2Qbanf1Tnity5OU8J2tNQ
         L51w==
X-Forwarded-Encrypted: i=1; AL+hErErlYrw1TZGFdQjHgFfq0Nds9v54KdOIDVHX1yU/E8JRHQ7EqPZuIuCHcmBIeE19oS68yTHxKQ6unpt@vger.kernel.org
X-Gm-Message-State: APuU4Z+GbFx0Ji5tc7HiJItCajeYxy8/BYuw8mQ0J6qqUsSEhbBOCSIx
	ITh1yr3hlyrHMFPn0oq77PUdeqXfSipCiJJT+HeWUTh808kDaluXGVrIWj29+aomEOMc1C9sdv0
	k5uXr8jSXoP6qP/m1qbSBPNHhuq3Un7X6IGPpwUsIK0dn3XJjDleHFXw+3NCbQnb4
X-Gm-Gg: AZFdTZfPEPrWbYZtcZBWWdHVYr881CM7bjp/ujkS83P8rTyk7In/4cFstXVS+AcHtXJ
	gTshTvvGXKHUBe+V0alPQfRx46QRJNLGMk+TZNd1Lt9sjJ9SWJCU6aZCl2N6LWI2N4LRLYbHAR+
	9mcL/mfqi3aBA1z3gzfHA7ImgqstjBtX1NJbwj3kPJ2YHavs+PV/6W5ghsYCgP1b3isBVdkPv0k
	mlAkyA1PUAMNXQWdpA6Wxhf437djaAQxwiqMziCINFuil5FkIK++VlbBNgAqG0cwVSPC2ruKhar
	avwCgO62bh9TGtLgZWk775f/zRabbmJeZLeZx49RJpoyCsowD0KnBZknF1iXXkaxYR3jubLHPkX
	jKhC8Oo6MlRZVu66xM+KtLPjQ7g04A9Tls9QYlMExy7dbx5/tpoj3EIcv210u+7ZoKLx5Q6o=
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24137160e0c.3.1796038482519;
        Mon, 30 Nov 2026 03:34:42 -0800 (PST)
X-Received: by 2002:a05:6122:464b:20b0:5e9:397d:b197 with SMTP id 71dfb90a1353d-5ee8af551bfmr24137145e0c.3.1796038482077;
        Mon, 30 Nov 2026 03:34:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae66053sm1149387466b.19.2026.11.30.03.34.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:34:41 -0800 (PST)
Message-ID: <0dae7ebd-26a5-41d9-ad93-4c6c705e244f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:39 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/3] arm64: dts: qcom: lemans: Add LeMans Draco EVK SoM
 platform
To: Gopikishan Thawre <gopikishan.thawre@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Kishor Buchi <kbuchi@qti.qualcomm.com>
References: <20261123-lemans-draco-final-changes-bringup-v4-0-dbfc15cd0883@oss.qualcomm.com>
 <20261123-lemans-draco-final-changes-bringup-v4-2-dbfc15cd0883@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-lemans-draco-final-changes-bringup-v4-2-dbfc15cd0883@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX7z9srjf8fO2N
 aG+blyYXaMM2WmDGIR+/dyVb/uLRcdN0ZoQTIO56pHmiH0ZHAzWLhAAptUXcnHz+yS2dyHPm4rc
 WLPmjIFtSVT6qn1Y3FbsujyQdet8AsgdIQVHvaGMFE5PJEwv/XFDnHBEh229mv1lrXa+ywxQVOe
 jcai6P+skqD+m/LbtSyUhuwcMBmIQrcjbIBKv6jpyd/+ePPIlhKRVAgwRJXNkWOroN4yiwejV/a
 1eJlbe8816+R4fuRXkMu/ojUYdX7RI/5jkeXiaL/xtbnXMrXwU2qfqjGCw8uLpG8NyFux2Tht5c
 xlw9ekLk1rc/+pQDK3fkom1u3vx3HZgckr3IQJKDxbyeYaCDpsZt4KaVGbhHe7MmsIRETO4AVRU
 jlP/O965XcGRxgYSBf6RFUZw2IKziQjHMEf71NMsTXTWkpUuAVq7eULvLtLwh1TG2BE53OiLe+t
 nxDVOpmLpdRQYQ+E/IQ==
X-Proofpoint-ORIG-GUID: kTIbgnCgxHglSEQ7LWQzGg4rjnOT-IOe
X-Proofpoint-GUID: kTIbgnCgxHglSEQ7LWQzGg4rjnOT-IOe
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d5f53 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=euxRR8iBoOeD3wgwRVMA:9 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NSBTYWx0ZWRfX6w8ryuVLyG5Q
 d25mMUTFFOAnzVjjm7cH4MyD9ly5///BiQqWFcu8UntLoW7dnE1stcapmXWfKW4CFPXVmLY0HAo
 JPPGpekeZnElMNwmUOtKFISZjYl5PDs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300045

On 11/23/26 11:53 AM, Gopikishan Thawre wrote:
> Introduce the device tree for the SA8775P/QCS9100-based LeMans Draco
> EVK SoM. The LeMans Draco SoM is a compact compute module integrating
> the SA8775P SoC, three PMM8654AU PMICs, and essential connectivity,
> designed to mount on carrier boards.
> 
> The initial SoM device tree includes basic support for:

[...]

> +&usb_0_qmpphy {
> +	vdda-phy-supply = <&vreg_l1c>;
> +	vdda-pll-supply = <&vreg_l7a>;
> +
> +	status = "okay";
> +};
> +
> +&usb_1 {
> +	dr_mode = "host";
> +
> +	status = "okay";
> +};
> +
> +&usb_1_hsphy {
> +	vdda-pll-supply = <&vreg_l7a>;
> +	vdda18-supply = <&vreg_l6c>;
> +	vdda33-supply = <&vreg_l9a>;
> +
> +	status = "okay";
> +};
> +
> +&usb_1_qmpphy {
> +	vdda-phy-supply = <&vreg_l1c>;
> +	vdda-pll-supply = <&vreg_l7a>;

Sashiko points out the supplies are swapped

Konrad
