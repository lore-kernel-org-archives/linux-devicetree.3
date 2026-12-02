Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226930;
	b=VJDkJtTM3e6ksGtSR2otyxudJ+6WCBG960OHdGtUv37FWM49TL5yipSQ4TEoiUBvMMXR
	 0wK3C8oOK8u7jQYISa7qhMPU5C7zahq09rJEGNcGB6QISzFbcVSMkSc1dYyWUuIP2kUl3
	 Rpj8wsfeJdP3sxh2TFtePPZqgD+J+7JT3RrmaxeEvRa4yMbWhOvwonPHDMASLC22H5yxr
	 lxFfTkqlMgJG9zgBC7MWuv0/j54pOWTYy+Jls2j4xH+WNf+/fzRJQJe9sSGqbKvPfRoOq
	 3s6+Ho6ADOR6h4KfWAk7+FXeRdHv3/YDR9k/6bLzmWbyNKrjckMN0o68OEKje+15nQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=;
	b=AtsR3qxEOZrS67+CaBa8wKpdvS4R6ZhDq39limTQ01Ra46kAOUFwEAvNXkg8PVrBv7I2
	 Sx/KLmstT3hQdBf0QtZ4pqYcqNxHRX5+psvfIfosWzenGHWsDqjnm6LAN/W/x8kUmH5mO
	 PtDsrz6AGaizhPL5GOVRCi0j9M0plE9KcKEZpKjZ5CfBZwui054bLj972hWwoVlbzhYcY
	 IC2KMLbvsKKkkgx2tT+erfCBCPZtfKtYYX24Zl6YUfI2+4saC0bf8c+tKgY3WrWb1Upvw
	 Zuk5zQi2qDz/eVbtpGBqKfn6o/mXYfdh4R6n/O6UmbJEHra6yx3QoE2nwmztcspljAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Tn/GAVd4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MfUEuEgC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87933606A323
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 15:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87933606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tn/GAVd4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MfUEuEgC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQnRh2604922
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 15:55:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=; b=Tn/GAVd4pSpUOnTn
	3N46iZYYggCZrRqAWa3bh7HH88m4Hea7QvUYUpkYIlewMoKI6cxmibKcNkz6+f5v
	gK2VIA1hOSYbE+OgiDFNA3Gk+tTSXgIEPMQcM7pYKd91RqNsUUiyF+YoJHVDbJ04
	B2AV5YQstSkKUyBUyAax/cBlyelDtultmOHJY+1ypQQwaO81i2muY+MLgMVPqLge
	L/YDrQOiVWsOTWlxAs9luIGPjZeAd9Kiu/NlCvDeTGR3G7lA6vEo0FWaC+sDhyyR
	GREI4Yt8/VGfLKo1Tjd7ZgEl6rUfkMFbeVwOogsi/GU4QLipBQM5fzIMs53qLDjr
	sxhlPg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56h5eb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 15:55:28 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f1f1f2ecfso131115185a.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 07:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226928; x=1796831728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=;
        b=MfUEuEgCcnjZGby5DfT5KkxbZEp7a8kJJN7sQg7zxZSTm4q8lJ/Wjyu3oe9KH8CHPy
         jIf0GwP1gwynI59YxXPu0ceMkNA+laxNbouJ5Ln6f6F/KkBC0qo1XMgm53rSnGKlQRXN
         57HpgQntav0F4DQ6oDGUh7ieXCG84h/EIgGinjwEYY9I0MP4PYe3cS4QTf2D9JdVtrGg
         fIwrD1T+VOdIptyOO35FaKk4fVA7xgCmWbhOCxX7Cs4pQm8O6UVb/q7uXRDriQcg+ofz
         f7+pEar7j8Epp1/Lr9TKghY+UDgqdpUSTc8O1/XLraltTLt6JKtx5whRJMlIcf68+iQ3
         F9eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226928; x=1796831728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=;
        b=QkPaI96b8baMpxQiaZeWWJgNITZpO+UfyaOWx2FxZaxQAJyTH21ZCTNPcrChspRqvL
         IFbjnSVbT/v0d1z0YEvgHdZGlbTMkSmmauVAL3epsZQ9T5Zz3aa0+SgqOAfdC5zLJENT
         VBBf9FcCdpJL/1bVWpLc/dsdw4H0VLVcnIN39ZehOSSZ3ZxR1+C/8sC7QUMPA4TUJ1H4
         vKV40reBzjjDA5c35gpOdFRyBSNVu6RnmpEuCbgEPdLxyJDbr6JUw1ZBKpWu7d2019U/
         Rssq1I2SRPyaKKn5YcoGVPQBKTG+5+rWTzhuxJhiwdUQdkQQ/TDd8zSBv8LDBY5w8E+a
         m1Nw==
X-Forwarded-Encrypted: i=1; AL+hErEIgqcbjVcYWoJ7tK2lUp9RE+mVVFjE/lJO8B5gDkcsgVx/xAtsnSpb8iERQDyJq+qKj0k0BoXKho7Q@vger.kernel.org
X-Gm-Message-State: APuU4Z/jHe1NgmQlRznA6XmNxmGynhUeA6mfrOH+4Kb0gcwSn+iakUyv
	74tMCZWoO3X10VdnqdLEkyDNAdJNaJfP90M/Sq4BCt7BIZXlkVcGkgEnzvoJE8WImOpApnt2O/5
	j15a9BwhXOCRKBGd0w/NYs4KlE5hn9kf6VNq3BIl+PzumcwtL+tOYZ6YcNEXo2uYz
X-Gm-Gg: AZFdTZdwa2Jj4Q7fkkA68TIkcDD+thp8rE6NewqjX3knLRD9ETJPnyyOePsJZZbBkcj
	g3pNFWiptt9AOqDyzXH/30Dhn/NN8fqXlwYbZ/i4WUcdmfMk6vpx5b9LED58r8X19X3XIUoWR3T
	vpMP7U84UNHVJiVFCN84lcGA22bFvRZc37VwVwr2MJ6uYiEsphIlqfmvrNSLugKuOrJ6JEXVOu9
	Xe1sG+QiMi51VFGxgMKWF2d9atQeMjc4KUxKcUMsRpF+mKfRXsLgSAxEzyI+JctK5ptHMwU7UJu
	fhUe+3b11hZSXu1WzgU2r1qjTK9DGDv94B3L/W03ZjTLDY2uFzFs10V5/wi66+wXZ5KpuheXqId
	+F3v5Bv8ThMZFu5WeFiUAIpsjlGN4/6PLUY8DuyXjBFg2/9OWSti9VBm/L6PcKTKcdZYWag==
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5902146085a.3.1796226927480;
        Wed, 02 Dec 2026 07:55:27 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5902141885a.3.1796226926870;
        Wed, 02 Dec 2026 07:55:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1353725466b.64.2026.12.02.07.55.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:55:26 -0800 (PST)
Message-ID: <ac53ff36-1a22-4e2b-bd5a-9478eba57628@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:55:24 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: lemans: Add graph port placeholders
 for USB Type-C muxing
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261119181349.2017404-1-akash.kumar@oss.qualcomm.com>
 <20261119181349.2017404-2-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261119181349.2017404-2-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX6El20n9CFiRg
 NoJcqqw8DU8nmNO5gFRRZLHLCHic5Y/9Y8iu18MNrfeFar+nsaaW07FmI5mWtMv7yiH0IT+fWcj
 K8AJ+qE4iNfoK88+LjvsuQpOOnQ9JxbsxTucZDaRw5cKAD9BNqMH7t0hIWStqGtHu2Dqv/Ajwqd
 LhhwsTJmea1RcIotY2byHblZ3ArIqzLthx0SjzsmNbHcVgWz9bZnpIZpNnzl4mVIvWue565BOdh
 HBSfnQmyzSkZJ4lsf9wBVSfy8ngCGiYlbCdbuFpMXhnWZP3e8GhFZLyho/NNwKenYOJPFqajfWR
 QdnfV/NM6t9Yk8NnGDoYedok/opaPfNkp24JOtYWxHGJpZ0t/pBK3THfcPEwGbcEVdxhQQ9Fu2l
 xguJj+9DBdn3wjnrvQo0IUsgtssAUGtLE6P5RJGrb03ZgLfWoEMja+FT6daerVRDx1xFENrXIs1
 1ABO8IJoccMaFqA9ssg==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b103f70 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=455xNs2XuH0_5goC6MwA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: tm5X2GKm-DzADpM_GjAX1LrDes-jQoNK
X-Proofpoint-ORIG-GUID: tm5X2GKm-DzADpM_GjAX1LrDes-jQoNK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX+XZAbuQVHXqP
 K8ySPOnDWMC2X1eU3z4cpGCBACNeYvMWKTZElevzcUOehC8RJVh2W/PfA9uIt0tTAhr2hLyrK71
 fRQN0JuN7+DzIq7o5DDutytnEvIYMT0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

On 11/19/26 7:13 PM, Akash Kumar wrote:
> Add an OF graph "ports" node under usb_1 with HS and SS endpoint
> placeholders, and enable usb-role-switch, so board files can hook up
> a UCSI PD controller to drive Type-C role switching and SS/HS muxing.
> 
> Drop the fixed dr_mode = "host" override on usb_1 in the Draco SoM,
> since the port's mode will now be determined by the role switch
> instead of being pinned to host.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---
>  .../arm64/boot/dts/qcom/lemans-draco-som.dtsi |  2 --
>  arch/arm64/boot/dts/qcom/lemans.dtsi          | 20 +++++++++++++++++++
>  2 files changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi b/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi
> index 1001b6b81c31..6861cccabb2f 100644
> --- a/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi

This is not even in the tree right now and should very much be
a separate change

Konrad
