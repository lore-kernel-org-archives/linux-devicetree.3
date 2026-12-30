Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622149;
	b=M6YnljS+svkcnzhijgaqhyAVBOd7pqOy53HgeXrT7mx5zojLVxvtPJxdjYj4CuEsHkhC
	 VCzrjyO+/6HerCFItXkjU24Nu39fMCbTcmcHDagJ5F7P5uLx0LUNhpYFJcOoIw6yLqmts
	 BYsQy8qKK7wvjBAICa2AbX1MPkH2C1/kuL8VdW9qq3mqqb2oz+U1kBD3Ki5B9Mc3jUwMF
	 Euq0DHpp8Kqkb8jBgRPLIhHnr+MMZxflh7KDyLmub/nLjBSJ5L3Iv7lPX+2/hgZ8mF6SD
	 iuRAfKwTlGNbmRqlif9yd1QIY0XHHnBbhii1qMcM7IkrF2pkbhvBcFq4oBT9HvTuzXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622149;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
	b=E7MW3BlUB8gZPzWnUWBrpngGDOXoE8WbrrMxm6UDHWZgr9FFmO0aFAsPEosQWPLIswXB
	 KIlbKcdmQRgOm0WvSCF+4ZkwJnRIEYksw7iBTSojR9ZpUqUbJJjxWKMuanDyAZdJE2qYF
	 1mdtYpMyrlo1S6ctJ2QVFpk16cD7skj5ev+h5kCzM9roZjEwAOD8pHK4gy7lD8Gc3IJcC
	 nsH96e/ti0KV54S6vvOgOwWRDmtQ9YihwhfWUAfSFLjQsrOXJXTQYvdQqn++G07SWFc45
	 VM3mAdW2E/54k1THHuhOcs24G+Muoz+eGlUoKWfS1YHcp45JfxNItqecvcU90HqDdFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hexnp/1K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hTFAI1MC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EFBA606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EFBA606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hexnp/1K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hTFAI1MC
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6aB7a2475486
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=; b=hexnp/1KFa87nJGm
	68bxCLsevQA0gl4BhqAipYu/tgBp7LGa5mnvFPY3dRaVZiHVqdgMvxMBkggxlGNN
	P7HYtq4WCtThwD024Oe9qFeKl2oM2ygxz3+8Euc6nk7XW6etxvnfE8pumfUpsiPv
	Se4w3aOpa/tVJATKHgVQjg50lOx8C24LVye393kSmSFJLp23lcBL5YxKROx7SbZJ
	UA016FNuS8syFByrrPGdmUA9QWZoZ3421uVEEN6S+EQqK+x2r90Zk2uHj1W4d1sD
	9TD5IApHdtjiFqCbjjXdfRE+GR8FiP40QsKh2MpgFxv3F7gsLiX/EgcRMAYkBeuV
	osX0ZA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjne26fn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 09:15:47 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce457ef96a1so4873255a12.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 01:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798622147; x=1799226947; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
        b=hTFAI1MCFhzd4w3qmeCjlzEAGitkfnhVAA+69fFRYrFnJoXlDfHOlLTZPOtV6jYv0l
         Z3/hOpr5fKCrFCCyVBO03NU5MLgY7tuxjmppdaBVLqYNjIZz1wUgIRRltYOJuLPyDx/X
         9YcqYOGRfNqHTl7XJgdNjzhEjpdfiZit87RiW3vN/DpxmEXGemnTqLpB+P5VdIPT0eB5
         wuZm/ZBjnhTlc3QuxSL44Tf8RhXUxSQV6V7uf0W0a/iC01umtqeFXtKLTggULwmh6sFR
         QIYlm/lAm9p9XdF2/drtS689eG6qFDwEUEPHxKsb6hEpouarca1lkP66p6SH8hKixpMx
         VO3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622147; x=1799226947;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PqxSBqQ4PoS8YKFBsMLeDn9ZZki9oMXi8SJIA7A23E=;
        b=ZM7GeWueuHLAKsilewu9E31LYUQxtEWhz38mzAxa6bvmElss+eTBmPm6BN7eeINDiz
         w8Z4KiqDj0jtOWbEzzy2EOktMvzsTE1knGaUb2sXyrgL2BQRDEw7tEgeaXNmIHNqw53v
         b4jFfNnJp6CMEfjchkIaho9XsBmNA8AvqxneLEHSs4txwsH9YfyEiWFEeTGxSdWB/F0E
         VFcuEBYnmeJFHy5eX+JzQOsdCLq3lolYfm9NPok/ns8v80WGff9QX9/iAYVzo15dqcht
         4jZ3hM8qzbLYDmwECOuiTxPbRRzWQY/SX8UCl1XR5B4pmO42V18sKiDHb0uwQ3eanJ6b
         zqJg==
X-Forwarded-Encrypted: i=1; AL+hErFb8/iuSB4YXhYUHD4eD801n5cI/b3f2UqK2LGep4Tb6ZH+wcUfv9XZcqu1yBq1JeBvFPdEEEI8H2yp@vger.kernel.org
X-Gm-Message-State: AB4q+uEdtB5pMpTAHa+1wbTIDePqve7CHKFs9mO2nFIIMMXY4bd+0pMb
	7ISuBCYiw31H8/rIgp2jyNFKZnbOfazXUcn9XpLFvlW1fD1qdbw5bArb49XxfDim9P58Ho36Xi/
	U8X1Wa04rxpl4el2xH85ApRND9NYMemjuTtcYc8iW+9RKqF5nVmzhcgAXsavE2pdi
X-Gm-Gg: AZFdTZeLE0WLJmCm1ucMPzhpTBsH+ZzB6nVD5CAoCgBezOhXCYZ89EJDSG8CXV22OSh
	vlOwV7q51YitPtNGlc8kxsI+zbilr1sr9pNq3K4PXVbGppQ364jGsCJHMVNSRgO9jffDWPkD71a
	1qVHFCbms285qT9YkNWv5ssfD4CAvbCi0Cz/HqDuHDWVnOrMHG+gAEDfj3gxnKBRHYvZlQcqL6Z
	jyzf/XfUUxeC0OyGGbFw2aN+QQPlFEcgHUHI91+WW7dg9jWx74syQVGEgviyDhrH1pMqI2eGKzF
	lVvxEjueej4jU8kDDkG831035OadsvwyFxzJwMJs+CyobdQmsZ/IsLsCLWkkCeyyfuX3ggE5HiK
	thrHEAlYgNbEMimNUSFj4IdjYS1bcJ2D1vHvAl2GIZ8mmcKiufuuubs0d+ztz0yBSI8Dj5jdqZw
	pK/hteTBUKd2aRAGk=
X-Received: by 2002:a05:6a21:7016:b0:42e:a076:7ae4 with SMTP id adf61e73a8af0-4306c87664emr19036607637.37.1798622146802;
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
X-Received: by 2002:a05:6a21:7016:b0:42e:a076:7ae4 with SMTP id adf61e73a8af0-4306c87664emr19036597637.37.1798622146335;
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
Received: from [172.20.10.2] ([223.188.109.231])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d142a3dsm23086631a12.12.2026.12.30.01.15.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 01:15:46 -0800 (PST)
Message-ID: <a467d24e-bd92-41d5-b7bc-b87986602a56@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 14:45:43 +0530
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
Subject: Re: [PATCH v7 6/6] usb: dwc3: qcom: Enable VBUS override at probe for
 default peripheral role
To: sashiko-reviews@lists.linux.dev
Cc: linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261228135115.2721732-1-faisal.hassan@oss.qualcomm.com>
 <20261228135115.2721732-7-faisal.hassan@oss.qualcomm.com>
 <sashiko-outbox-290510@kernel.org>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-290510@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 0OfEx8tEOQu55br7nqrFPQrnSVR1nlmk
X-Authority-Analysis: v=2.4 cv=Y/ZtIReN c=1 sm=1 tr=0 ts=6b34cbc3 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=pzFReqgUe4YA5DpiufVHDA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4X8d-wMobFMCbzPk4VgA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX+fJoy6ffx56z
 kT8ABHHqEediR5xH7vhlNVfOFIlogKYemMF8DoZhbRNtHz27x2HIM345O/n02hEnbpl1V33NUFg
 95iY1JJIuNGIo+G3lnquMsVOkkRNJGo=
X-Proofpoint-ORIG-GUID: 0OfEx8tEOQu55br7nqrFPQrnSVR1nlmk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAzNCBTYWx0ZWRfX2BFfS9qIshYa
 RybQzJ0JbKFoG9o50Equtd06KwbwFk5q17LxzZ8+KyafFze2/OG4QfL9lbp1qy6HuHjEwFwXBV5
 d00tSKTfwYo/cynJs0AJyHSwxA92A6IbNnqwSNpWvN5VPwmsNgwXabwUkicsIrlGmj//8Jswqiv
 aTuPpJFE65YN1++40CpdHzx5KHIAknVUrfsCExa7e+min6o/JoYx88U9VhdtyDM/14Lo3ygT0E+
 m0qavt6ukCWVIp+hui0z27GJBSxf4VX3I0zU7yLWHLfRPUICnKHp/Bb1hSeRMxNufr+H/7AqwW5
 xTssakl0xX3fe3Sn0Tbjx4oy8j/MG/01WZ6uhXPTjjIINrcAFfvBjyM7vaE7p5Rm6deejlfvRdC
 AxCXOsrAvtEfvt9++lcnZCWzm81Y3+R6j+9xbbcN7E2ReKzqUyvM3r24bb1HEo0P+S0DDXQGgnf
 Wxg1LawRurexX4geUfQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0 adultscore=0
 priorityscore=1501 bulkscore=0 clxscore=1015 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300034

On 28-12-2026 07:38 pm, sashiko-bot@kernel.org wrote:

>> Signed-off-by: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
> 
> [Severity: Low]
> This fixes a regression introduced when dwc3_qcom_probe() stopped enabling
> the VBUS override for non-host modes other than USB_DR_MODE_PERIPHERAL.
> Should this include:
> 
>    Fixes: 21188e8d6d75 ("usb: dwc3: qcom: Implement glue callbacks to facilitate runtime suspend")
> 

The override was only needed once the platform started suspending with 
power loss, which this series enables, so I did not tag it. Happy to add 
the tag if the maintainers prefer.

>> +		dwc3_qcom_vbus_override_enable(qcom, true);
> 
> [Severity: Medium]
> Can dwc3_qcom_vbus_override_wanted() skip the VBUS override when the core
> forces peripheral mode?
> 
> dwc3_qcom_vbus_override_wanted() handles CONFIG_USB_DWC3_HOST, but not
> CONFIG_USB_DWC3_GADGET, and checks raw DT qcom->mode and qcom->current_role
> before dwc3_core_probe() resolves dwc->dr_mode:
> 
> drivers/usb/dwc3/dwc3-qcom.c:dwc3_qcom_vbus_override_wanted() {
> 	if (IS_ENABLED(CONFIG_USB_DWC3_HOST))
> 		return false;
> 
> 	if (READ_ONCE(qcom->current_role) != USB_ROLE_DEVICE)
> 		return false;
> 
> 	return qcom->mode == USB_DR_MODE_PERIPHERAL ||
> 	       (IS_ENABLED(CONFIG_USB_ROLE_SWITCH) &&
> 		device_property_read_bool(qcom->dev, "usb-role-switch"));
> }
> 
> Under CONFIG_USB_DWC3_GADGET, dwc3_get_forced_role() forces dwc->dr_mode to
> USB_DR_MODE_PERIPHERAL and Kconfig does not select USB_ROLE_SWITCH.  On DTs
> with omitted or otg dr_mode, dwc3_qcom_vbus_override_wanted() returns false,
> skipping the VBUS override at probe and on power-losing system resume.
> 
> The same mismatch occurs on DWC3 >= 3.30a, DWC_usb31, and DWC_usb32 without
> extcon or usb-role-switch, where dwc3_get_dr_mode() also forces omitted or
> otg dr_mode to USB_DR_MODE_PERIPHERAL.
> 

Same as the reply to patch 4: probe cannot use dwc->dr_mode, and SA8255P 
sets dr_mode in DT.

Faisal
