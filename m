Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535374;
	b=5fZaKG+KNbXi/a1yD5vKO6IUmjAWh9cGH0wvFNlSAM00tAKtQ4F0T9TEIQdqaNAD8ytx
	 ljFxI6e2R0a/Zj3nPE0x4jbBcBXIm/DYtU/OPpgWn/s151ZC08Skfva7Fx82iL8yvykwo
	 64PSL81wCpfcETefTV8N/URYmqpnFXPaW+QeMqF/E9QkMDckksQShkvYi9rCVemQwf3NY
	 Rpj70R9xSpj9lsVs9XfdUWVIRchnzfMnmzEeGTqYNIYmJJOMcE2kGgXvW+jXybyQo+Y+e
	 YW60N4RuQdVgwZnR+asI55vZuSGYvxs0RLVo90nm6hkseZsbg20gCD0N3aN420N2BvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535374;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
	b=EL1N2/h97zkrdgVgVxrb3rnokl7MpybLhCow0vtT+9KV72BJtJjpXR/o+RlLb0uNEe8P
	 8pDoSzSxHJEcijB5IqMwx5/NhIdtk9eBY7CpRQlDXvZ+1vkOsKDH7pQmrco9SkcXwvC8s
	 iD4PwqiGKODNeAHlVdSDQTbR7CTjtvYe+vnPcIAWPwYWth0LMfZG+qFX//J9PqwDzgGD+
	 lHRL452sZ3i412gnlNwVsgCJgclKrpBNbQBtyIZTYCI+oMblcL8EQz7HgrTF/ZeH68dLU
	 hYgrLA3N/VjbiQ59k5HducKaVbCJhFqCezgbOHnY9u2kD0t68DDApXDIP2aZuOhz7Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPT5lWDa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bKI5/zb1";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38D8606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:22:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B38D8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPT5lWDa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKI5/zb1
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8jXp045889
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:22:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=1RBS49PlerkMKYPzh+hjrkvP
	8uCqMEKHLYs8XwL2w0c=; b=GPT5lWDaseAfzQEjnwuBRHE9hmypMBZse3yRDQQA
	fjNu6w2Ex4XkzRquYPLPGjWWe2XoCkMJWH50zs+sLrp1YjY8+QzWO8a8uumyjbb4
	AHbNFmYPjRxOyCSfK/M3/Ovkamccb8FqDfzVsCZ1tZV8s2iynovHaNm6RqBfqK+P
	UNRry7UKbb8RMNNadi0P4UydBcztStNTfj2WIaMKtfn/qgD58YHOcWgNWBkM9S5x
	YY6idTncjDrWYTfsroqwmp8sKwogsCG0Bi0zgOGE9lJ8k23CDcOfWg0VTyHD2Pgp
	9TODjWQ0hSlqqZEBU8ArXSHoSOwj8Zopi5B9GbzatRp7Dg==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgku0y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 19:22:52 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921246186bfso17751696d6.0
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 11:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797535372; x=1798140172; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
        b=bKI5/zb1EQW/85aRSfR8UCbidIi72OCUnR0VkA2Nr2gBQacmdZ9xQzNwaFsFRJmNz2
         qwfGxIAidFKSDRPObmR7JGfuIXjPh0ENcIZw1chY5OoGr09+CLmxwI+i7OnmQHbXrdaw
         8yVRCrlDTGf8bEjpo/XKhq79eEkN+nh/nAOUFaxM/bM5h9SH7X7GXc4EI7pXX5RcKJYb
         J1MN2zEvwtbFBqnNyVACGtJgF5COEqojs45x8jCBOdoFcD8HrRivWbDo7tznVsOcj3xq
         vwID0Uxj0KQtqrDG6nah/SaZ6R0Xx1HXgF8Dmix3bxaIb8DEym0YIPZczJrRDVCHtn9+
         Y7mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535372; x=1798140172;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1RBS49PlerkMKYPzh+hjrkvP8uCqMEKHLYs8XwL2w0c=;
        b=W4U3pTOPjV289wakKDb/ugh6fggAEArNteKDfcBjxZixDPBv+VpizHn6ScrXdXRY1O
         zygfOLQ5C/2pICJpQX0AEQmuiEVT1QXoeWIGS7gKefEnQOdK/hH49WUSICfdDxFztheY
         nYYwmHlV7589g9/1yWo3aqqBbqRHIYN2QpvGl4kDy7fgrHLXSCFZ8V8/dJNoZj7IqTku
         FYfQ3zuw4mobEdpSrtHdjdbitV2ZhIWUMcDWv7NDDFdDOHO/r3SfV15JldKEFzkmDMYl
         LSLvR1y7VlmRWmtjrFMb25vIswhWp8o+P3lI9mnO9ShfdfPOiGR1YUSpSdALxXLuqCVT
         7mww==
X-Forwarded-Encrypted: i=1; AL+hErGopqCTi+2eKEmlscmUEDUtm7feZQ9Aug877XVoNnvkQCHHklCA+Zt6bafFtqZK0nL72PLR0fTvCTU7@vger.kernel.org
X-Gm-Message-State: AB4q+uFZgBZhRbuoI00xocxeD1Rj8VDUoYkZqOZ6uxCZlOZ5TDopIBMz
	scaNLEkvZoPGDYO7xHAAFZGyZybFTzMjC3ZJGmQE7jNrSytk4j0iQcGQ1vm91Wb2+ANI7x2zIvj
	WXNS7144mXe/Q0iwPdB2yte+UuPiiwDX6eri1J2FiSzE5iE7ql1VW1fglE671lxuK
X-Gm-Gg: AZFdTZekGoL46MVjWzF0KVdDiM1395v3MEg6V4SQG+p+2Qgic2DGzV326gB168Pi5no
	s2kXkIhh05ywxI/7F5Xfit+244BNEXGoX+KATpzKXe/T7lK9f6lqcJVtLgLHpuxRAyBuh7I3O58
	K4CJztoElww9YlPEfoAgynt8zmx2mB6ne2vmS7Phds8iyyFZlJ00ZUz/Shrfa5FMFido8m9zz8x
	+rLRq0gmYcRwoeJp/nXVFmkYMEmxaAGQNgSzd/1D1KDZKDxgRpRUtXImc04m3lOkBBTWKqbk8nu
	49FLr/KynTi0KHQmfwHz/gsdHf3YVTCr2Hhz0Aus/rmw9+uILGy1ql1+uerQGzis0UEDbcdkEXm
	btJWELHaOV1O8jWM953Yln7oQEi4+Nwd5Zwj5C1Oe+W9Ulg70uev83trdSkozHpksjWLyRDWywr
	PFkfRQYk97ogNHxJU3dCkoLaLwj+0mpUkKprObrQN5quR/zH9BqYOD4ZHR8LJ2KpX1lhu0lQsn
X-Received: by 2002:a05:620a:398c:b0:94c:9cc1:df3f with SMTP id af79cd13be357-94f11622943mr386979685a.25.1797535371852;
        Thu, 17 Dec 2026 11:22:51 -0800 (PST)
X-Received: by 2002:a05:620a:398c:b0:94c:9cc1:df3f with SMTP id af79cd13be357-94f11622943mr386974385a.25.1797535371397;
        Thu, 17 Dec 2026 11:22:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040ca62sm1914927e87.53.2026.12.17.11.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:22:49 -0800 (PST)
Date: Thu, 17 Dec 2026 21:22:46 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
Cc: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        vikash.garodia@oss.qualcomm.com, abelvesa@kernel.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video
 encoder
Message-ID: <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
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
In-Reply-To: <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
X-Proofpoint-GUID: ZS1uTOL2Ls-yWGcE9I2fIQMWS_Wra5Bf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX3AXC6h3R/oIR
 6dn9x7aJmQwh0heCZsX3wiIZEAc6YDeCWMZkucjwtiZU4rzukq6laB9jV+C4Mn68FCkcj6RiAM6
 7/rb2wp7OFw1ZYEdmZokVO8HbQ/BxLcu3X8EwbsFA6JPFrrcacpxDQklOA4lPp65aa28R5Kr5lB
 LMW90IwnHgNfGLFahNy7OcaG+BoXEfhYAKwHldgJowb+G2UKjel1TVCyxqXh4c8ev9OsCf0d0+e
 QSvnJk3uf7mwfeiXQnCT22Av9B7jsPSNu0z2DKLPY8wANLqiWjfzeUimVcJE/4h2yXFiEXgIzcO
 ZDLwScdbW7PtQh4zs7VIhw5ukGRGDAAyEpem0MlUqmMoQ1adQwgs+9TPcEtKTH4ixdo4123QRgZ
 ZURhDMMSPCi/mbp9E4u5ys0PB8GoAwY8IQMCYyeRQA8Ku3kQBrL0O/dKGha3/xNDpJGngalEWFx
 qRP23OLsEXrIUyhDyAQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3NyBTYWx0ZWRfX0BcID0FrOTrh
 lfN62odYl9VGzeK/ivIyMTR1YkPLtX1SQmcdYX4Po3l1lZqtx5FRMQOMztp6TFxYz0KPf3p9aYu
 C2ar/pICrvfF8YDtWIHAqhNmzggG20A=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b24368c cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=COfFiGo_tbYmUevP0K8A:9 a=CjuIK1q_8ugA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-ORIG-GUID: ZS1uTOL2Ls-yWGcE9I2fIQMWS_Wra5Bf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170077

On Fri, Dec 18, 2026 at 12:16:23AM +0530, Dipayaan Roy wrote:
> Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.
> 
> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> index 58158b51fe29..7f15774f05c8 100644
> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
> @@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
>  	};
>  };
>  
> +&av1e {
> +	firmware-name = "qcom/vpu/qcav1e8480.mbn";

Looking forward to getting it in linux-firmware.

> +
> +	status = "okay";
> +};
> +
>  &i2c9 {
>  	clock-frequency = <400000>;
>  
> -- 
> 2.43.0
> 

-- 
With best wishes
Dmitry
