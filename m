Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803675;
	b=48jxSmArRXYtEkZ1vKvOEvh0bfrXqt8KJuPegPm+LRE8WExY4xT7VDhIxMGVAIqCQYTB
	 q6VOF/JBNh9SN5RGnC9JwhtPf9XK42BjdlxLE4WSosPdAour2GpXJt5PFdeEGiC16TlVR
	 5CoiIgFcokhc1B6ZntHMn3/IOwj8nFKTvYqQQBSRERGFk4fPwvw3Ls6ygN0Pxli8ate5r
	 xpcTcFLH0VTKpiVMcbm0nOlesYIwP4D2YD4D8aZQyJGBaFJ4wZRwoDthfF7AAz3fyG+Tc
	 6BvPSQCzIuSDcXulSXSxai6mhZod9MqnV+36Xk1+d1WCT1MDxFH3ftzFzprVC/i0iyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
	b=Ok+1kaYogdgI6pUStfKpvPWRjBDueCyEBX6OCi5Ps5xTWl7kpi1PBLIsyjXRmV3DV06G
	 KxQuwvXaeWaAUdAuJLLb4OiQVyrgt9gHi6Irc+3zt/iQHOsC3OvqbHt2W/D+w6jg1vWaa
	 12privMroHnP15sa1aBRiyrDjztimkfBCvPMytQnDPpp+Me4NdZ8VgvXN6lcP+LuvjorV
	 ZO50iTnKPTEjXHirfdmo17vUxw8c43AMjchGq0jHzjfaxbY+FSD2KJ4yZ7qdwWqsea2ts
	 VLyLs+gwM55l8v1j5ohAu9im6PYi3XmFOTM7EDVSFdRMZwl0JsVjjl7VaohD9NkuDrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5E75lUH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A393C0QE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD749606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 08:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD749606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5E75lUH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A393C0QE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97ZtgU1929115
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 08:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=; b=o5E75lUHxnkQXzux
	km/g9F6zHRpMPZA8oSEDHc/3YZ/4B3rgBy7nOuj7AMiyLKkXi6wfJoPwWcX96O27
	SQliQ05xbFHaPimjuaaPsqwvbPvbgUzGoZddHpRp7mpf8E4k4PcqatuRAdtNS5JV
	z30oSqYR10GDZJAv8DnZR3Aq76XpdGYuDkrwbF8uFH/fjK/tBEQ9VUwg8uxXYns7
	TPrjfIpUsV1be5K71HKOR1GUra166OemHOpW8CasCpQU2AYyAjPVvHt+aQm3OBJl
	3JM90y51k5Qnu95X9Cxf0Qazt7s/d03Uv+6Pybn87gRqze77qeR7sjo00HZjNwbb
	qpr26w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amg72g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:07:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso1531971cf.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 00:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803673; x=1797408473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
        b=A393C0QEx8/P858Zk43noYxPzU9b76/L4VZqv+legTmcy5oIN2m37hyN3HIJUFzyIk
         /F0u2AslS2+hcHm52q1oKMakGAWQfy4uBS+//65Khy7XRSFNeaubI55jQNfflLjxbuVp
         5U6H8UrM5bpmuMiuc2kN11q8ctnBTupDb9cGxPXimlD5xn+uJnsgBylf3XigvVIIh7C7
         v43d4/6sQykuibxwIXpxX3HQvSrpjes/E0O1DyNFDRbiapMAlEMdkqABYSmaung2qU+F
         h9zRC17o/rHXmj0fRWhBwREy/53YSBPYkxpVRfSmwF2ExKrWGzjGju1/fQhU0bHU9rc4
         EUcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803673; x=1797408473;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
        b=kn1SABnvEntOyrh30tM2TIy9/hZ/wK0FY/p2UOyhHfwyQpuCTw4caHWtyf/8rg38gu
         y2Y6gGhSyUnmUGIgdYUa2Zkcm7lQp5Q9pnD1FgzXm+mkVagCYrJXdNNy2SoN7/ohCAKU
         j192YmyR+i5BPWFXnYx80TIZW7un4EMODlKLkojFdPELn/MDefzDWTJh6fTfCdR6kV8u
         WQz4e+tnm7oyu/OC7ZTsZZDPMXPrQgirmcxpV9aEVevxNvHhAIbsBcM1gFVpkI82x/r/
         agboun+3JTbIgNzyWQK3OPeUSNl60yol8QGCAMLAvWM94Bbz05J4l5EJ1AbgN+PrC6xe
         owvA==
X-Forwarded-Encrypted: i=1; AL+hErE8Xf1ze62T4QC/yrveW248Y3r/Kf9j9fpFGL4BrpN2AsgvKLr7Hs7xZTcxk1gFt7s6XyTkX/TU+dgU@vger.kernel.org
X-Gm-Message-State: APuU4Z9/2dwTR9xnAAHQ1DjAxgkiX3xHhmZx4Wn2Q6Coy9EYuEroIEv3
	yHDlNXqEyC6gG3uYfMlPXG+Uo8aEbidE9Fvkgel4HdDj61YkgaUBnA3Y7cyEUTGOvUTLMisCH0t
	p34kNrIghhuX+xL9Q++0L5HjnNB82669R1TsBDm0BzOm+3h/+NzVDLCDLa5PfYsyB
X-Gm-Gg: AZFdTZe7wowiSvEH1XDZKFuwblpNUpa9yMLjx03ZNrpyBLY0N7PsxzdjG1SfWELl0TT
	SfJr18C4DAPDtBGCwGv+PjzOxCrqiC0LsFklkNMblt8XGcaNn4x5kkIrYILfOIoDS826C1yrr2D
	rar7Eysv8zwy+Gf0uTYBaZjjrIO1d2klD0QXI1yCYXr7G0GUTq06rgwq5CCMuDRC6IdZVbJBGWS
	OySkvAw76iyR+BoGIVvJxIVeV9iaWgaOdrA/nHBCHqN4DxFSjWuO4wJtwR+ktENHC7Q919lOC3d
	936wic56qN146CmAteaqdHBWMnAzoKh7vvwb2rFzRgSdHgF7FnqNWx0F9+S+9zzWKUENXnPopmf
	UZ+oWRbfEIZTo8YGihaCh7ABGa/7r4gScG0FlhqF+pZIBBXkh/Rxmmwy9tmWjV7oe3rGueQ==
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5233091cf.0.1796803673125;
        Wed, 09 Dec 2026 00:07:53 -0800 (PST)
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5232761cf.0.1796803672554;
        Wed, 09 Dec 2026 00:07:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm56963166b.39.2026.12.09.00.07.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:07:51 -0800 (PST)
Message-ID: <cf4a16aa-77b9-40e3-a012-ec4b3f97ec89@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:07:49 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sdm845-google: Fix battery minimum
 design voltage
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ct2IUZwEZ8jrrHcIKYoPbEe-p_NurNGE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX5jtHsPrx5878
 3X7G/cxNMl+fM3+s4bmsQjsP6mWr/o7/UL4liZ/NmqU0L4/nAg1ZBhR7klFx8B2AhHtUkgrNtNO
 l+Lrv6tJe1thODuJdV2PUuCxWZrttd807cn7lA0J3/Sbn2VGjB4Eaq8gOdxlQnjf/BE4Gpd/+PJ
 8cRsiCL/SWftgwFKaPVRrcWdm3NhdxNw5tcChdgVRemdy5V2H4IT1vy3DnoX+k4a3ifx26LZZd4
 cBsykli0DSxPKCWU2zt+PkrGxrAcdmQtCLWpn3Rs9R3lcc/RxmXUM/wOBJVJiNCXslyYntxOLRp
 zpGE0rWJwLWGHSGmsEDsh5vnQK3FMhS+bFkLbylZ0DioCUBU50xzZMgU3elShN9Vvl92gCXqEWJ
 IDubqagWQDjEizaLca3mBeXUC07LbGCrGONkIUFjGRSMAFhb5s489F6PzgZ9qqhlA8sbJnEDCTR
 NEG61JvnOZFbcZzxvDg==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b190c5a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=693wIOSVd_ZVeExsg24A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: ct2IUZwEZ8jrrHcIKYoPbEe-p_NurNGE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX02Nqhx4IPumk
 heNDAs2lpzjVDPTCYCnNRyDB8myki/5LQjdrF3d6Jb2hJoOuiEceaoymRMupwxjoaV6cIUvMNeo
 FeHUd7mjT+wEICOvP+spiqXRC0dtPKs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090029

On 12/8/26 12:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The Google Pixel 3 (blueline) and Pixel 3 XL (crosshatch) downstream
> battery definitions configure the PMI8998 fuel gauge cutoff voltage to
> 3.3 V (qcom,fg-cutoff-voltage = <3300>). Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown well before the cell is
> drained.
> 
> Update voltage-min-design-microvolt to 3300000 uV on both boards same as
> vendor does. Vendor critical empty voltage is 2.6 V, so we're very safe
> here.
> 
> Fixes: a678adbf2d22 ("arm64: dts: qcom: Add support for Pixel 3 and Pixel 3 XL")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
