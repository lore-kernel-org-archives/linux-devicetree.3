Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796281505;
	b=JDI8F6IyHmTMOGfA9wh/7MTX2Fh40kA8+iPXVrrVQmwcjr17yCU8sLvyNEQK8Ib6K0pS
	 QWLbu4yle9tCKDL7KcpV8LCQXogdyLCSEy5PR5U3cFqkECck5gG6bP3CbqWqQ3PjVelcM
	 Nz87ni0YO4tFJi1TLTX3ADfNwQfxuwoMk37PDniDTtgWxX/B+jfwKffwB//qpArK8d6w9
	 rxavXYxivb6mUIzkpdqeUHAlyow3tROhSlH5YmSFNBg5cxEVHu1qEq79UL09Mf/wBNxgu
	 R5/Ckq/7SDhbK2Liv6Kq0wCjSvDLefXsBUBE0gzRMKwkgYfZ9u4dJoXYeH/yC/b3IhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796281505;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=;
	b=vxHz25Mb3rpoZPhSMiV2gcBcBK2Av2jm1Dx26zVvsorcktv3amiPxQK/SYkJkdTvy/6C
	 NH8BeFvfqS7ZQ3Z9LnIxuxTZRoDyZ7g8Au1eg4BytVaqXsPTGsiyk1SlmYsrhllYspR1C
	 3+HLDc0BPtKdfsQO61gqkarQ7rcuL+QJJlDN9zc9dlOO8WHpwSEZmZBTsdcFivNMHh9EQ
	 GsiuoasEjW/g9k+lrF0MB34jGXfzomC182fvptAjWmYEYvMXmsvCXLczsfzeOGSXlWeqA
	 /3SyE0LjzG4uXEMg5gEPX8HIXk0eV448IzUB/eeVcOtUbnr/Wt1Yf2DCOjoc39gXXJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOJKNlQI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="dL/wxN5G";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9AD606A332
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 07:05:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9AD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XOJKNlQI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dL/wxN5G
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36jxhH2837704
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 07:05:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=; b=XOJKNlQIpibWr70H
	z8q9hdNimaKViB3WgcQazqxP/EpfyH8yIihY93fgyqrjpLETE8zPvdAPc80aagvI
	Td89xzB6aKeRzdsogYGV58DVMFJdkE7tLG0blHNR5uOY0mJnVIMHI197nxB6YpGH
	wlMiOU2Rh6+HunRVX+VIaa50nhWvBfSko6yCQ9vbMB8w/g0exNPM/UgllxDs9XDm
	kGWKLwMgVb5KelV6K4R7x12CcTuhmq4VNXS/NdiWN36d2vOIvzb/W5mPbUful0RN
	Lx+yBpA3R+ZL0R7GewjK+G5rsbKNLoquCeE/lv3wxgF5i1YejzFcq7kwHaTm8gz4
	FvLUug==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78f9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 07:05:04 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so8437908a12.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 23:05:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796281503; x=1796886303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=;
        b=dL/wxN5Gl7+mCfySTB9WSvHCsofVcjd8x9TIQtOn4niLlv3phwiabr1J+tcFHC/cIl
         suYu5pZaueNVjhGzjvnfaxN2tHc0yTH8OinEn4H4LKdHqdKnj9aBhOuNycgOFHRjkaRO
         FS0iMbFUDB/PMNwviVcD03aymXkdJm8MV2AZLL/9UKYKIS7zPbb+AZO7KxMzfMdJxhzu
         9chrWPul0Zkycdfo41pB8Fotcy7QxHGdecdDxckXGWynM4hHc3MQvdI9eeXWOQvGMsBP
         w7EJQMRX2KrbkkjlP87QZadkbjWGYIz25lU5HBykxsa7RAFxiGaK7zq1HA3j5KC1/Ufm
         C9OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796281503; x=1796886303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0MIyr3I8LTPezN+cPichHGNWuvubpn4QC1T7Y6EH3c=;
        b=mfiR/JSH77vX7Jvg5CIfRGWRsaibl5T/04NMk3sPcn1H1ywnVVQTCzSVFDZE9X428H
         ZbiGyZiO6q0Ti4w06X1TsHjR13IM59Uk1iAg/ZhIfel65kil2KpmctgvrCiG1bByTBxY
         rwkYYTaiY1lzn19gQtNxXfjboLj1L6+jcpeArQYM3Oil57WXzG4m5aPisg/RF+xf8okY
         CWA3Eq/vEweQ0tov3StMUYXSEmJr1Uc2R2HJaTuumK51JNks07c+BqKNRN1Wagtc9dyT
         2EHrCBSDZBYqTBvJcsbBWTaaOSliN3Hv0wT6Dvf+nwVit0mBLLRXOc144SpoefDb60+k
         RhcQ==
X-Forwarded-Encrypted: i=1; AL+hErGHa+Y6JTzhlnblhp7CsyoRQqMK+OmYRVTx100OPCkwjJoBRiTDA5SgBfZoXZMXTLn1/zbWQRd8Vah1@vger.kernel.org
X-Gm-Message-State: APuU4Z/a6sGAivw92Rs+afurGQeQJyGjlgdDdOqJRBXFgsPIJb6op/MH
	3HQI/spjD9fyGf9tMnh4oKDGOXrLiFEvwUA/kljdIJbkLy+YGyW+icfKdokDyReCmqeZCAqCLsd
	bk320U+WRj76xU+IlIe+8jg4LEKNVYyXXPvTDgS73hD8sjkCBuQEGrPbEKkMVqNKc
X-Gm-Gg: AZFdTZdcKYrH33Snla3a/3qZfh7X9caS49JoV2pV+22vL2FpnsKChrhjoMYxcxcng9R
	a1JVBp2zIhlLORRNQdrIrchwbDVGQTGCNc74Zr9DquoD4GyJnoIJZPbdkbNOusebn7iJzECkmZB
	rFbPoBSgZjuW8uqmoOnY1FIwjtp5iTBdvFKk3nlVqnSs5TS2iHECJ6kQiSf/e9J0ip50fG69tJZ
	vtqDmB6sI1n7nMuv/FiauKb81oFfhGoXAqeyeQ5N0D50Kroz9kcfRDy8Pl05KMN+qiseCCOJ8qk
	CnAMx3T44BqXo5NK18KUqE2vKlQNT2NpiCg0WBAeXvkZ/YNiEDnyboHbKOESVdDi1CwazzDfKRS
	1zn7svuEkpmiFXasEXPP2LDQ03NOPN6HAA94N1TR96unnCkV49+zWHzZamDhqx7ZzVB5FdlMn7k
	ZXQA==
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b4fcba964fmr26057112a91.20.1796281502877;
        Wed, 02 Dec 2026 23:05:02 -0800 (PST)
X-Received: by 2002:a17:90b:1641:b0:3b4:fcba:8c57 with SMTP id 98e67ed59e1d1-3b4fcba964fmr26057086a91.20.1796281502400;
        Wed, 02 Dec 2026 23:05:02 -0800 (PST)
Received: from [172.20.10.2] ([223.188.104.51])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c784eab9sm2871837a91.7.2026.12.02.23.04.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 23:05:01 -0800 (PST)
Message-ID: <bac9843d-d77f-49be-bb94-2a2e467d00c0@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 12:34:55 +0530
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
Subject: Re: [PATCH v5 07/11] usb: dwc3: qcom: Recover controller state after
 power loss in system suspend
To: Peter Chen <peter.chen@oss.qualcomm.com>
Cc: Thinh.Nguyen@synopsys.com, gregkh@linuxfoundation.org,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, krishna.kurapati@oss.qualcomm.com,
        krzysztof.kozlowski@oss.qualcomm.com,
        Sriram Dash <sriram.dash@oss.qualcomm.com>
References: <20261123104727.1539149-1-faisal.hassan@oss.qualcomm.com>
 <20261123104727.1539149-8-faisal.hassan@oss.qualcomm.com>
 <awgBe34JQQ-Z35kz@hu-petche-lv.qualcomm.com>
Content-Language: en-US
From: Faisal Hassan <faisal.hassan@oss.qualcomm.com>
In-Reply-To: <awgBe34JQQ-Z35kz@hu-petche-lv.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfXwmL10XNTz6Hh
 9PcXVVE+c3CYmtC22IeG6EtWXdjIR6XvXFlavMRzALQBYOIERUXmhTSoh4zxDP3uKAeOB1hpXht
 4mzkmp3apuZ+I6NTC/X7hg6uK2HsEwz6wNRWar7Y0P8ILoSbiz556wFp2g4g6wv+7rIzGh/eUj5
 sXHxjd/tG1UogmxFjk3KIfRmHSXKMcuHRwQGVzAlXTvGDOf8bDamRWI5JvY4GEv6FHx1Ee/VKFW
 XXYOU1qr7V53ElTDMH4sLwG/CRISu7hzQK4DG+yeHxIE7B3P4hzLVhySVskfb7dQtEH/1Fvab/T
 BLCkQABZEAGctiDwDFslDViz6twMb2kTiXO0RkCo0EQtdbQfEAV2BhECEbTqapidet2DlWIbwzJ
 JkNWJt5ILrr7WOMFfns/eka6U7S08xb0O431TsWfqjME0IAdokN8wT8/btRqhIUTQl+4OpKQtnx
 gEaoae1PFN90NGmAKzQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyNyBTYWx0ZWRfXzyRWQyYdJAYZ
 5FMbrm/v2akSRpoqIBQ+MzIWRzf1WF/JoaerGGifla3tVbKNyAnuSPD0+ZJrZutYKMeNjwzmDpb
 pmmxY8YZioKdnAyALSg8rDTMaX5RxJ8=
X-Proofpoint-ORIG-GUID: jb6XXvKL_S6arXHcB58WsN1iblfAqCNZ
X-Proofpoint-GUID: jb6XXvKL_S6arXHcB58WsN1iblfAqCNZ
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b1114a0 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=P9BdI5F+mvP9aojgogbvCw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=o8eEje62bycTRHO6m7cA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030027

On 26-11-2026 03:22 pm, Peter Chen wrote:
> On 26-11-23 16:17:22, Faisal Hassan wrote:
> [...]
>> @@ -741,6 +773,9 @@ static int dwc3_qcom_probe(struct platform_device *pdev)
>>   	probe_data.ignore_clocks_and_resets = true;
>>   	probe_data.properties = DWC3_DEFAULT_PROPERTIES;
>>   	probe_data.properties.skip_phy_init = true;
>> +	/* Controller loses power on system suspend, even with wakeup enabled */
>> +	probe_data.properties.needs_full_reinit = qcom->power_lost_in_suspend;
>> +	probe_data.properties.xhci_reset_on_resume = qcom->power_lost_in_suspend;
> 
> There is a xhci_power_lost flag support patch for dwc3 at [1], do we still need
> "xhci_reset_on_resume" or could totally re-use it?
> 
> [1] https://lore.kernel.org/all/20261125181116.121-1-26rote@gmail.com/
> 
> Peter

Hi Peter,

Thanks for pointing it out. We can reuse it fully. xhci_power_lost does 
what xhci_reset_on_resume was doing here, so in v6 I will drop the 
reset-on-resume plumbing (v5 5/11 and 6/11) and base the series on that 
patch.

Thanks,
Faisal

