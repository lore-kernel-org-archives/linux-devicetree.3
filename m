Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656410;
	b=EGsCBUs5yCGEi4dsRPs3zNkH0a+VZwETHSW4zp1ZApw9UoSbJbW+nA5IbL3oMQwQzjDn
	 auZw14EuKehQpN8ekrqA2TmbsI8ONPOf5RFa+GutxTxn6Wh+i0mIdoRGOjtF1x0ddoHLo
	 8g/0OWd0jSzCumI3ylfbC9cCSR4SAGTD6quV35L19/VLzdnaFDYcxe04dgbwTFHQgZtLE
	 x3jx5VOJO/Ulqgqzl+NAHyX6/gBTrIquA4im48FJaK/XTyLgKhyDbGWeZLbFOMTcwhqqT
	 76p5ZzBOQTtzk885PqLfE3+aPWfInV45fO63+ZEx0/+IySLXYFMrGoOrnjZnbqIr5mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656410;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F7Eu2D70XejY9OsUAcj76N2LAF3FKM0B/h4TZfuMZp4=;
	b=Iv+ywQtuznorLxCxbaD/tFmHkf1p+jZhfQXW9eieLtBalRjLVL+epYDe+XzacrIRK80e
	 vHpU+ZHXv7dfUp7MDwPDNysHWOFP8/927HrOXd3A4U8BGS8+VCf/PRC5JLK4GrngCc3B7
	 p9DrfGHiIWSs+9JoA1n60f12E1ILD1rLqW+31rx9zNTTMuI0rbMtd68Imfkpn3ejLWTof
	 JvJ8Hgc40btBF7UkjD0Rv/miv7/tiYBEBvxPj1ZSlZzxNFtuopzZZzdSdymRoDii7OO8X
	 9rPho9IsTzikftcdlHlf+FxWUv4YsmAxJbi5PgmVB+cm1EweOjPqLgQAu9CQIhg/ryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rz0nyps7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sj4dGr2h;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9650606A696
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:13:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9650606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rz0nyps7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sj4dGr2h
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AR7xQ840454
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 15:13:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F7Eu2D70XejY9OsUAcj76N2LAF3FKM0B/h4TZfuMZp4=; b=Rz0nyps7OZyBNvSP
	EZRN1eDdxOmsEWdflDVQIpBfcoyI3gkhi0AUy6IMkDZf7USt4AxeVHgxN8fz198u
	+svhtS2qzQWsS58g4v7CGGOt+3r4kHaJFSGJSnFm3DL12dcGqypOnG66bmM6dijC
	hQJPhHcwUq1+8/LI+Od3e5MiIDS4LNyfnUQx5B1G8l8afO6gHXWBJd5UMiqd3/d2
	qWGpOEf38bBenn+tIfTquznyeIooFodwltIjTUA7Z0NO6/ur+Iy7BVJMrpfizAq7
	TyCFGYXbAJ1XOu4hZ+Vtq4L5N5iTO8CdH8kmZnSLHQbiOyu9lh3iNv3vEKZahUIf
	X671pA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9j7my-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 15:13:25 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-73a1cf1638fso53412137.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:13:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656405; x=1797261205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7Eu2D70XejY9OsUAcj76N2LAF3FKM0B/h4TZfuMZp4=;
        b=Sj4dGr2hT1mBrW46GnRTvpR03IgDSiOi/bgf5zYZh5BBc7xE4Dm0XVmPY3GMHRPrRw
         rhRdRNKM2GfP8D2lwPBuRRCrkDfYGRV4Y/xUsVdjsE7V9rpz+cPfhMs1BLlnPRu/p4EB
         abu+Yg28bleRr957ZPTy0RGmzVUNlnmXchoYIJCG5glQyjcE1OgQIdGClT2RRQFsTy5S
         dRPwEzi8lwD7n6Fvf6VFmPPiwFn0LPxjvQYsXfm3/RkrY4/x5MmMurDy/R9a6w1/6IOd
         NcuPXjnf0Bmxdj1AF89VSAl00lTpC3Q+UntrO+qAdW2XvcWxXwEiB+PL2C0qTSz8e4M0
         yQ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656405; x=1797261205;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7Eu2D70XejY9OsUAcj76N2LAF3FKM0B/h4TZfuMZp4=;
        b=FIBDJqJ0aYDdo/2zI+Jw76PEVIxvZC1JLd9RY76KiGcQfQbKRG9WtvsKIguGrB/OJX
         4Ek+TWMvrfcLH0e6yC0XEOisM17LIbBVL8+4LHHuCj7lgWBtoIiR8morNgqrLvx5pUgs
         cGeBk6yW27TFsKcDbwIQmOlbScurJKhT9eUZ4cyNG2l/YaCsvEq7cDWYrd8Fyn9hZ78m
         X0WVWGDHfM7wD3cirhncSczZKj+SGheSBlAlD6sXxRIAdHepIdn8e8f9mk67Ph/wnpMw
         oURwL8ChNSWrQV0IIvvMzlCgxPDXVJnHDQ+W4qaswNBzajR+J0UH5KBMCN/r70btdmMJ
         wYCA==
X-Forwarded-Encrypted: i=1; AL+hErHp1P+o/9UDZPktSxTxmAYViXdIRNzecSPZpXFnlz2grUolnFSEISpvZkJaonFPBCa9oE1LkJ1G2RDR@vger.kernel.org
X-Gm-Message-State: AB4q+uFLSOo42Yli4dgmM2pnBtNaehU6BxvOnczVxz9CD2Mpl7EIBbJ3
	2U89WgS0XEpBcH45veicdb6E2z0hOzSqaXSaT82SIV6BndYydTdrsSvKDLS0FT7KDLIfAC8cU1X
	A48tR4C/daPUYcfI1SQk4VcMlHCNpRtQzUTchnvYbeuVdPQ6AVsDBmwPm8WhqthTQ
X-Gm-Gg: AZFdTZdua/Ro1Nx1EmZVaReq7T2Jc/V8vG6SfhHP/XqZYnyReuhU6ZPqMPd+j99fcgD
	WRKu/7HJw0qBq5e0tbnnysdMhWigk/WFRKHKnPELLnxD6vRB92KbxhTxzzbJAxT+C2dnLWcYjw/
	4VTJlh1HQgpZlgePi//Greoon+Qn6R5fXIN8gkpo36bPCwCVhVae7XnR4btcJx3ecYhgp+9wX7x
	md4KwXY87Cj0Nzz6JR8GBNoqoqaEymqx0oeH3iN138uEowQLtHh8hU0YrL5gVduMqZJ8gdM5pBm
	vaHlub/5MVRUT7xZGdeK9dJjj1c4/Ndv0/WWnkS0jeL2nGTl/KdHu44xrhyLnhh2fnzTVePg5vN
	lCXWrct91QJFy1JrTf1NJbzr8zH9IGT0hhBL6Dr31Zy4DjH+iQ+gE6jDHeQbhNDvo9HaHyw==
X-Received: by 2002:a05:6123:400f:b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f02fda7fbcmr3322495e0c.4.1796656404633;
        Mon, 07 Dec 2026 07:13:24 -0800 (PST)
X-Received: by 2002:a05:6123:400f:b0:5f0:2fda:7eaa with SMTP id 71dfb90a1353d-5f02fda7fbcmr3322433e0c.4.1796656404125;
        Mon, 07 Dec 2026 07:13:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b6f82sm432094566b.35.2026.12.07.07.13.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:13:23 -0800 (PST)
Message-ID: <eb63dfe9-fcee-452b-b41f-f9f0850b218b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:13:21 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe PCIe M.2 1620 LGA connector
To: manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Hans de Goede <johannes.goede@oss.qualcomm.com>
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-2-adf125da736d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX+JY7Sg6iLKw+
 2bKT0M9pgoNoRynuSzfY+V3gklADTRv3HSSquE+1NNN/Pwv54Zfor1ocEO4rOHqux9hZdAy/NjK
 Mr4Yrk60S24JMfD1hWjACELhu0sKmGcPDDdxTW5uEhPb5E1bOzLaoQ+8nbpX8FSxMLgWE5Vo8Kp
 2PKfLjA99jWos2ZaLz1whn1FTJFrM61Dfus2xG5GWwhZSjmQc1zFiIU5Dbs6OBMgk4swBhL0yx0
 0Z49pqe4tUjfpir69snBWkDg+8gexZtFU3BVANbn0wa874jTFn3OaY4UJjh1l5RiG8MloGqtQcm
 jKMk0gVMPw/1THPwz0+xdpzR0lgYe3NAD0wY0jSLHo4HwToyOAO7R97ADT95ZpWjxiq6xYvhows
 MkZ73VEg64ouGpQGkKmZNN4HGJ1eDYrcL26sFg18SEA3dp2pvEkMwgm9sZslIqvJwrCfEVh4cg/
 1wuQs3Lp5d5J5b3kToA==
X-Proofpoint-ORIG-GUID: Y0ogJ4mVbJscvGgkxS_2emZyDVoHX9th
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX2tcETI6OD7zL
 h38u5XHZAzS4bG+5CcScwaS+vd9xCwbQMtb5ThB+ZLUAKkX7P2BjJEPvNfXDh5ieUSF4skLda8l
 +7+5LMjZAeLOf+AkrMOLnconkZKAIuo=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16cd15 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=bSY5WmiMFAF6B71_VwUA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-GUID: Y0ogJ4mVbJscvGgkxS_2emZyDVoHX9th
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070050

On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> 
> Lenovo Thinkpad T14s is found to have a soldered down version of M.2 1620
> LGA connector. Though, there is no 1620 LGA form factor defined in the M.2
> spec, it looks very similar to the M.2 Key M connector by supporting both
> WiFi and BT interfaces.
> 
> Hence, add the M.2 1620 LGA connector node with fallback to Key E.
> 
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> ---

[...]

>  &pcie4_port0 {
> +	compatible = "pciclass,0604";

This is set already

Konrad
