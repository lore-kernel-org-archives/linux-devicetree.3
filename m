Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504326;
	b=far68aMTZv9qtDTTmH84yqNdCr9vxXIKT0yJzrr1UxkHD8kZ3qVDd32ujt7qXqL5lO6l
	 Mqbk7U0YeEimf0eRNTHtkSL3PabUtw3y8og08Nq3dVb+VZ+ugknemPYEV/gcxB2AoI3Ra
	 swA6ZG9tdjPJFoTRPD07KY0p6g9ZZk2eszfURbzMCiaFdrHSSnsHs7bnFqvWxZmBAV4Ix
	 VULhaaVeyr/ayIL1t62J7uZik7MNc6qwmK3NfcRDa3mMDX+9wASGFnzxBCG9mge9vq2/z
	 A7PfZevrBSLSNoXpCH5w9t+BK+c1HiX2m3U40lOH9K7MjXfnvaqellRAz2DCPnt4p9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504326;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=;
	b=1/rSnZFUHiAO1c2nWBELbEpcI9giVgQ2Av/JbcIUPqTmMLeAuLzdurjZ4Ctf16y3t16g
	 w3pgjz2wfe0kd7s5T99XLrsOKSsUc21QarqTxlF7flBMaN2Lq8H2saxrXw7wFjeNSUiKJ
	 RdgmzfK2DGgYS87RGVXu9aXDLX18g7xyBm9wq3vtHrwhV2aFO7uKO5X2KuXqzpWdmFHSV
	 1ejgjXTZ7j159JwkgJTnZmr3zw54RXP/+RA6VGfbIMczDdI4xsv8MualEKnDvez2fnmtg
	 vPKLTi+1+nQ8Wkgsjb0EY7PBdqOU5srVuimJHP17wcou1IVDhfqjc5QzrBh2TbWwfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciwz+25P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqdNO64u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 530C1606A332
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 530C1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciwz+25P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqdNO64u
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iRKE3859801
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:45:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=; b=ciwz+25P+89suH6n
	D5e8JUygSfRGDSvY2Sb1+58El+q4luOykdBAnbdXsGRj3WCqXCXyvD3U86hc9xnm
	cGdCgOLAeJg9VM/sMDeLlXtIby4PLmBw1slx0NTahPMnl4Q3yMZuVbFZfoltxkAC
	f93ytAX1hJ2CKufEv2dY+kqP4ds/9OqRnvx6XCmxmuHwsbIqrsorxr+vMo/iXc1T
	rNL1boEilCbUsLAiFpI1taWjbDeYB7IGCOREw1DfbyLghdU5sRGiYKcTx0f0eW8l
	vN3JxMG2tXuzimUpWrNVQBdx1MznrGqfgfxv1MEnolgR153DT5tn5deiBnkMwivd
	ANM2Sg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce88jn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:45:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-56033a7dc23so969161cf.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504323; x=1798109123; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=;
        b=MqdNO64uE86vDcLXK9cMJ7IdZeWGtWl7qgDODcglwikQ4GqaaepnQEWI55l9570yuA
         cHRd70rvBH6xqDvcAi0imHGmqvq3KCdDdOgzdTUiprAzsH+oWMqOrlO8HGOCaEpkupAg
         1VE4DGGH2XsIWp8uLH29s/kmf0uJ4EuDvep7de99WxfZpD+fASDCZpvhv5gErp9k2882
         2W+hRT9NqUSG6kKpxjelO7sE5HCA9QeJb03mJ7OspJt7yaDQx05F/AMDmZgJBtqUvwB2
         NtTLRb5r/0Ca0GtczTHtFq9HV8qCqlZg5akLInSfKj1IsK+Ad79GvKuEdX/EITb8NxjA
         NhAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504323; x=1798109123;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sFxuhHSQvUiJjthhq606AUyWkw7W/TU2XeWYpgt7iBM=;
        b=20LLa9QiVKIGGDvc/VEqeRDBvfKvt+PqfPkKE1C+0Y7AZZQNTVT4D/UnOsH4PHIMcR
         Evi+3gck9SdX+VdOmeKrhpDJpgJWlTfg+patiWvdZzoZjKCSRBeunSHa3pkFfKyl2AhI
         /7gdWQETRUctb9/IukNMRNWa2XFaD4YPh0wiQIH9Jj11xw0qEqjNGs4RiAsNte3uy5hv
         540VQeld06IYEnSogrnH7GCGczpY8gmk6aoK/slqp/mWQsnArWucr3yfoka1ThBO6j/R
         j4h1R67FxWYFp67qVnGD1hwP9o4mJ+LVtnDj7B3BHFscQ2xF9uaMxhwvuNwrjIeXW7s2
         1QHg==
X-Forwarded-Encrypted: i=1; AL+hErGoft0RLxRV4XP6etcDmGunaFbBwhpB+oPReZYUgt7MEMNWH/ZOhcv5cRtBXL1kPAMJCDTNnWbFgVat@vger.kernel.org
X-Gm-Message-State: AB4q+uGnTRvS5o04W/4nCb4CfnWx/PZbuBLUmIT/Fm8fpEAa5o1aS0Jv
	8EVPSitqMg2VQ0OkZO4TWC2zVXtms091TxaT5YcpVmBikWs41nYgYUcGSbEO3fPfPFZLXsrEpN7
	AuOPbpqf/yA19lyyrGooMvOXEk2U7L1eiQRIE7GVjwCAL5MyAyEBdmn+I3YLdTGr6
X-Gm-Gg: AZFdTZcl0fMAL4DWC0/YpdbBJuYeN9mlhQYjzBUju0hema7NdVA63ihUhW2FvJtVRu8
	mqtXadjRpJMFv5588Z1PBRyiQeURf/A52+pU1kBG+Het+UA21FkyUhzStV7G9Q/0XrW2Sq4mAp9
	AzXiwUnGQiifo1CDOiC3AvRh5OYcdAzhRWDCjwQlmuUdPHfjmOwVlSM6qjAIwlu5sudbVhYSr4E
	FX8RSmpKsrwWtC1UmUNc8FvrRGAUUcLfsHtcpOGwNx5pQ1lPHTJHjV1fcLTloVGpNIinrBnxu3z
	VPnX6GY7vfZppnK8JF8DbSdJ1tbY/lPeWow4rhFVy2ZJBpDli5gLN0pqmmvxCSQC0eqcp9L4N/N
	/btD0SguORoIGvrXGIaKIA1HNAofAa3bG4jOnW4hS0KH+xpgm8M95M08pHYAooPTB+Jk09Km+Bc
	BRSVsiug==
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr21837511cf.2.1797504323394;
        Thu, 17 Dec 2026 02:45:23 -0800 (PST)
X-Received: by 2002:a05:622a:a38b:b0:55f:142a:f097 with SMTP id d75a77b69052e-560508bc349mr21837101cf.2.1797504322796;
        Thu, 17 Dec 2026 02:45:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5677578c04sm138487666b.79.2026.12.17.02.45.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:45:22 -0800 (PST)
Message-ID: <5a72b47d-8bbb-4845-88ec-7095efb9b8a6@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:45:19 +0100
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
Subject: Re: [PATCH v4 05/10] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-hamoa_evk-v4-5-dd77cb623734@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23bd44 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=OO9A-ilKZZ42odHBnCwA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: bawKVYJ10u24T-5vfE9o1w35mKNPVRXT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX4pfuxKFUQDL5
 1JZ0vLbJbXjjBPK1W4Yz9U0TDGogL6gzPn9i9ci3x0SFQRIyVFnNmj2vX+HO8G61+gLfocuDARZ
 d28J7eZv0H29OhYoKWrTWrZr1HCci3g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX9yiCaBkf3j2a
 ryzHhdOZV8yTgv/ZTX1j8P6bYyHbVmnoKVC3ogqXT6SkP11ui9XaZxqZmLX63QfNTNH2IWoa4fX
 cmRndV/dLqUV0VuQCGTsUMbIlqiZf9LuNZPEQg10RjpArhD7YQ/pMFfrJlRgUMOFsun90lY2oUQ
 b0looNRRIDEFbjQNw+a094ut1wvvHUvRGQGIefMVHH1dSTPInrQVJqDFkTR395maGnZ4gfkoTgG
 5ZcCZ1FLG0sqsVPO4a1a95JZO8p/YTiMwAlgoaNR/S78no3d8s9aNqs+LvMDPDHhVbFO8FN2yMX
 ucRz3XcyA6ud9VlUd6QtvW8r7ENb8kEB4xcCz/5i1DfW0LKIdO1L/CaVQSBVuJft7lgyFsJfeDM
 KanWezuqGzoGsIxT0HLtZafThfn1lZNfpwApQoZpgg8UYJGFo7e55f3vJgEEjOOl7Tx3TFHFlr7
 byURisvti3cipX+nEDQ==
X-Proofpoint-GUID: bawKVYJ10u24T-5vfE9o1w35mKNPVRXT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170042

On 12/8/26 11:23 AM, Wenmeng Liu wrote:
> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
> pin state, and add the CAM1 reset pin state, so that camera module
> overlays can reference them.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---

[...]

>  &tlmm {
> +	cam_reset1_default: cam-reset1-default-state {
> +		pins = "gpio110";
> +		function = "gpio";
> +		drive-strength = <2>;
> +		bias-disable;
> +	};

Please keep these entries sorted

Konrad
