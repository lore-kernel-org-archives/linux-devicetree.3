Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306526;
	b=caLom1afSgpPDi5bhpxZbmXNaBGJQfwXiLr9sGZoAvAWQNYlObW8yN1YrxJGjoF6G0Mb
	 Mlnl0FR0j5Mzdw0RUJbidz1As4HBcV5fXq9feYTvWqUD8DRK7rwIur8Ax3mCXbnYeVsHX
	 ZWSdc9nHWiJo5hHSdaf/NsaALUMyqqQtg6dII3GyG3ciP/H9AllaaIQ6S/iy+YZRjpOWU
	 H6gSL96Nq4d3yJXViAjp57lT5FQb+E+PCm6e3bwnprWjJMvhXzmP6GrUuvic+qVVACd8C
	 Indxqr/F/rEkfjg2/0Y943o2WsFUzLQovcRBEO9dl1DmKO5du78dqARvZ9+eUm6pK4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306526;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=;
	b=wXXGYWbQ0TopYpE9o6aGqd6++6yBEGsBbD2SCRhw3NvF6eGXqqxsSVgYg5xJDJWS0M8D
	 nSJC+y5ETEu4UgFPdGr84NwnvaSN1/FolE+B8hnEcLTSIaxUyBvNQ0B8qpqD8Iydj77ph
	 DSUgHeU09HdXuhSDjGSVlMwoA7OCH7IDqEY0pRH9Lu2SnagGArGdFPpYKgiFhnhBhJafE
	 zlxzdF5GG6X3WCfG6DaU6pWNdXi9WxMNDvYQ+amOof0EIcsX/DxmR7gJtM5uh+91Fgn1j
	 71hKezaJSNPbuiFPoj6pI1mF5XkIvAdRIGpuha+xewm8WCkXwmXm6EqCy9HfUIQ+JEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKvySVMQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="emUW/N0r";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBFE606A330
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 14:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEBFE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UKvySVMQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=emUW/N0r
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DmKxp3556980
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 14:02:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=; b=UKvySVMQLye1xK/g
	9WRsF/MSV4nqVQzQX1DxxVCGDv6UE8dWXMb73SEOaSCe1ZneDeD75qYIfpA6TDK1
	tcHvLxwQzIajnCJzwMtC55x+zpmbfxFSw6paOClA8jyPSZr8z3VFEMD6Q54b6lBS
	8fY7hjyj4HU0ap+PZpomHwVIXfQ1uxYZwRRT3qMI2BGPfR6RAoWFT7fO9sqKePu6
	nEl1CH2zyaQ2F4+mWaBIpOPFeaf/kek8pv32sQc7TK3VeHKbslVuAEDbdrOqQsL+
	oy8vwPUu6R7r19yETMzZjzlBoy/9VaNcgcK+fYCQK9txnpM9hHz/L/9o7SN4++Ej
	QGRakA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g41swh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 14:02:04 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc450e6e1aso570806137.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 06:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796306523; x=1796911323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=;
        b=emUW/N0rQCGs20inTjzK/v9L6jTawb05rE0czn1cZamyrAxPeBREQO+zzxzsUJkCIJ
         Ad1vZygGcbeCcDy1cXQ5hWiCOvdjLL+P5pkROkUhRbvtdFbM9mExw99iMDH5H/9JneUG
         CfKpeqCj6oLlW5JpsrsrTPvsXdr/j4orsPAU7pHQHuMnOivBgcfVCVR9oZ/QDpRwAAJ8
         jBHZx6BjmhJEgysum+BrqPiQwIQ8iW4cCj+b8JoJ10rirTN8ujgL66vRRUhfId3+uSWZ
         P4u5HklArmDLa6sePy0+H8+DrGhabIFTZwNPLtNKOsFTSnWDB/dy+oZncjooSzn2ZUsf
         cmqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306523; x=1796911323;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl1SOnR2tg6jZxoOE6jIK0SqZZURH9pHX97g6wLfvhg=;
        b=HlY7/Bj6QB8Itj/wtDj2D59U2GDOHlnmyEWjrAk0/pFwpX3ib1zVPNj69W9jLIvI4K
         KmfGSvk/Z88oc67nIhXtR6k8C3/yqTOQ9/b487I1iL1eO1OT6z5ZCoPl1d8sT8Kza4Q7
         u3th9l8itX02LbxQC6ouuRCnvDbpRNTflqlO0H8q7Y9XeM2DvMfIwgF24LESIKjTv4Ba
         7rgB1DkuSk2JjZboxH8zv5730GHmmXELkx6LGd+g3ksIJMk1Z6ZeVxk7mvjhXI3EjTHX
         qKxZuHYZkjf6LFvVq4PUMt7AJ+U6bYFNFD/J56PHj9ZrLolFZzZk9n2lvmXLSa8cM9YL
         oY3A==
X-Forwarded-Encrypted: i=1; AL+hErGWx79F4LJN9XJ+1oCyWkIOVbELfZCYgPyMuvtQI00LqTYlI/DFyfp4CCBi8uUC/ZOUpadaPksBm5oK@vger.kernel.org
X-Gm-Message-State: APuU4Z+lqlJVCpKctE+rsf3ZmO8mx2b4UQM7ykBY57BJK7fMjGDF/ZPt
	s6t8U2ZImSExN0dPj68FmdHir6DnI0djKOZp+VAARosFybPlIL6lFqnDP14MhvS/7z//K66C9uV
	6QovH9sKA1HsoSm4N3DtnhtllFPjYBpJobh+DGvcVGUDAGYFVPMgzXCwa/ocFr4Ei
X-Gm-Gg: AZFdTZc1kNpVPb9JxvTRzRh+jFgy8vQuG0w6yhOjVe3jK7cc9MvvZqMO1Ekz7UKOG4e
	MOcL6dtZJXjUPKgEQFCjYEDQTABysahtaZ48qmpL0FY57K0Y4P8X+iP9q4lR30fWKwrEctt9k1q
	q0U6Nn13jhGE3FFmH1ru0yFDuwaoOc48n41fJV4IV97zZsPy5X5USjNbP4ydseVLXwbT7m0SbbH
	UJzPqV9mdc+CVqOuOfYQ3dNnP9wV4hSw0l7p/GYYAoq9OYrdo/5UNCpNpgp5CLe28IzmfmgDD+M
	mBf0TfE07nqadKRzCD09zVPTVVeOLO+FlPzBSJjfSjclaAwsBBAYAeRDnjCUO0nMvrTSsqzwIL+
	XTloivlT51qsCIKENYct//bkbACi75IeFBHSWJkXT45X/nZxKpFM/arADjOUxXFZ6B+EsTw==
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1393054e0c.4.1796306521802;
        Thu, 03 Dec 2026 06:02:01 -0800 (PST)
X-Received: by 2002:a05:6122:1803:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f00f7cb121mr1392959e0c.4.1796306521219;
        Thu, 03 Dec 2026 06:02:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1484616666b.7.2026.12.03.06.01.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 06:02:00 -0800 (PST)
Message-ID: <cd7ac742-3493-401d-848a-774a6dabd916@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 15:01:57 +0100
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
Subject: Re: [PATCH v9 06/11] arm64: dts: qcom: ipq5210: Add ICE support to
 SDHCI
To: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com>
 <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112-08-dts-v9-6-c34de4f78fbb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b11765c cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=mjI6SPazyOQnTACZClsA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX69SBAmCtCKO9
 y73WOnOg/J7eGm31No+RBwkvREV5eSWHVYvQ7HxDv1XXdjr9HJ0UNpLUksWoZC8fX4xBm+UMZNI
 gZ37+1hMcDE0ohOQC0MaVV8lxg9vrtRbZMuzOGfaFcDSUHc4Hjdg7GMR+uddpK/Hb5Fwn14fRnk
 2OtXf+GTEJ0Ww4Ur44jnEfKcc3MW7JEZ9oh/kHmca0BcMCbkfwvPDThcha193n2x3aU8+M/XdEe
 JjnFwDb8VGH35lPfLLC/ihhly+sxTrn7Ziic1CauvEySKWpwLnBwsdoxJaH1/SVCq/KqESiHKfa
 9lacHgA02Am8GBYnRSkf/JwuL6Ij+QUAVtCEPov9hS9zy4YyjIXZA4TS16PXrk4tDxtohjHkfIe
 hHxlgUGLxXKOuZVwQbwvXwlPzOLGU9KF33tAQH1MSFUXUcqsk1NhwQGpuNo563mqLaq4yKGj92E
 /AFMb9BRu2bbiIaQneQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfX6f+F7dnXFL9b
 q1+SxjjSeNhPC/8OjJIsKyIpnBoM97c2i6sZY+viKw1FnPPPtnQ2SPXzB3b3lyms5NrWO85IV/1
 H1XBQoA7uZl0T4nnQgU3HGN9ufAG+ow=
X-Proofpoint-GUID: ZBHF9Bw84jEFjpBwnBYtDktNDN-Ws3bG
X-Proofpoint-ORIG-GUID: ZBHF9Bw84jEFjpBwnBYtDktNDN-Ws3bG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030054

On 11/12/26 5:36 AM, Varadarajan Narayanan wrote:
> Describe the SDHCI ICE register region and clock, and enable CQE support
> for the IPQ5210 SDHCI controller.
> 
> Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts |  4 ++++
>  arch/arm64/boot/dts/qcom/ipq5210.dtsi       | 26 ++++++++++++++++++++++++++
>  2 files changed, 30 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> index 43cdb981a4ba..aa8b37d837ec 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> +++ b/arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts
> @@ -22,3 +22,7 @@ &sdhc {
>  
>  	status = "okay";
>  };
> +
> +&sdhc_ice {
> +	status = "okay";
> +};
> diff --git a/arch/arm64/boot/dts/qcom/ipq5210.dtsi b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> index f3d688fded80..267255d2980a 100644
> --- a/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> +++ b/arch/arm64/boot/dts/qcom/ipq5210.dtsi
> @@ -164,6 +164,14 @@ opp-1416000000 {
>  		};
>  	};
>  
> +	sdhc_opp_table_300mhz: opp-table-300mhz {

Please put the opp table node inside the ice node, as a child, so
that it's clear where it belongs and doesn't pollute the global
namespace

Konrad
