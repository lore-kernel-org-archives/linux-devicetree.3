Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332654;
	b=fO0rcFN612Q0QDWBEjecL+bXKJt5LRp8zayFRnd0VJyaBTxhQliFlv49CEfUY2xnnKuh
	 Goxokurce2R4e1RBvKL3S2E6ZF5JezabvJ9VQS1DUO7ECdzbxprMULrYcEj9qxEqSzm8I
	 zQXlvrDI8jmNrby13dHSJ0f1sZ/QI783l6W7c8cvIeSTInBFL9UJsbYNPUYJQgzf7MdIW
	 ffmLL2VUYL/mGGEpGujHfcBXP9OXtmEE1GWVWaUB7R2CERQeVlSdWPdNXYM/SY7sp8azm
	 WBmOnnkl4F2TlEn3aJ6ah8fwcGVUFrkvVmYAHeyywUoTWlj+aFxLyj640i4i/SkVI+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=;
	b=5Tr7kd/vFa36SOlT09AGIAry6IStVXidfOadLJ7mwyZ4YYMQxHNkpVOGRFIvTe4CgOEL
	 3G8MCJVJrkbqwwugEKVVYh7SoT0Q0jgByyanS0xHs9JJrdAmZ6Au2gQyjGTHfliC11VD8
	 CMz3aAxP0P75GknFW06oPGJMNtineQqSAvVY+y7JPuE3SHTPTi0p/1daG9Sobz6jf/T2Y
	 La2TbVdAUSPt0A5GsDnhq4IbtKjN+dZTSKWFx/B1r0SuJNBEYUO33HC1qjOfbkB5vr7s3
	 TBhA1BZOpXlpRDDWOI1Du5JCf2Aqbjl/ztjl+V4q1I7p4UnQxnTYBCksuH6TYKRcqZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmk1a2wI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rva0+cAI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747C9606A324
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747C9606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lmk1a2wI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rva0+cAI
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9CnPa3215674
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:04:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=; b=lmk1a2wIpgUzBO8T
	PD9N8uJbo7T0JYU4ZhwwGP3JpGQ9/hVfpPCKBnWgjjMWblbPOMBAh7L7mM8900Qd
	VL4sJmjt0CYRKznwrqxdWfPtyT3YNNYWdp63PrteysN5g5quccxwI254YvvPaD+h
	aZ5lPc5XwqeeoQt7D+eCHxQTuUtK5RloRR8w5rGwKUkBy5E0NbYzGNoYWDokSWop
	n2tH9SJ9sfhigg4Fc3MxIZmdwpz3BccmA6apmYz30LTU3lhyFFmClFeOszvCW+Rc
	ebWDu22BycFPiR7KgLgtP6KgQSo8fVYc1WFUqCX+FoGPFLccb4C8s98X5/qXxRi5
	RQkLrA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtxtu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:04:13 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99f15942731so11242241.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:04:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797332652; x=1797937452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=;
        b=Rva0+cAINkIJxxIwrJLcicNQn1luEGtBoZrhaPHQ1xhpG4mExMrc2r9+DNY8V4Cc5d
         BughjubGNNEqXlqabuxH8uINgPSAIH1MwHxKKJfrIVkHD0vlAO/l/2x9+aE7dOWNxpBS
         voJtjjPebW5HSw1swHSb+AdlAa5sWabtbh213sUWbWFHP3wG9b+zVnrz9mMUJItzg/jd
         Ny4iH4KJ4S4uIK46qlJZbBPqyIQ4DgA2FYnZ1OO9d1EX14xREFMeOnDhQSPApUyNWDJQ
         OCwYY0J4vdR5TUtBMEz2oSx1kVnlKnSpAgstaU/20ysfIgNeXlp0zOd7/RmlsgKxXWdD
         SNgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332652; x=1797937452;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OjoBRPMQoodl655XJujrpjaj6NyMVP7KQwYFfssBhY=;
        b=uwYcINmeaKjKdBuDcRTeKDymfTgoW3oI8iq0rKdgUBe1fOQBlODzYSZDYAJBlGJzsn
         PjA6MfXgcDJB/eEOFG+nJ82HPiFpkEeelxFmk+A/AVS4WKqSZLedYRf4pvEv0eB0ErRh
         vFQoww+BC5UBJnzyB80AxPlI8YyvLS+FvoseSZYOZLfuxG/R5AW2XdGljnCWEgTEQyzL
         PSGSDyMLNRb/v/n61JwqU4rmEpapbO8yHwML/2kk4RuzUJWSPKDIKssuygaCgkblTfB3
         5nnNRD0E8Ly4ahnHMO3jHX81a7yQWEVkHrQM2CeXxqKAZ3oZN6cuZlt+IOpil4st8YGR
         quHg==
X-Forwarded-Encrypted: i=1; AL+hErE5jyb1b6ASgMyDokfQcS3ywisOmiGGyDyhkNyuUAbocihF8qOLHls34EC94EHOtTkBVi2c/lfFFdMj@vger.kernel.org
X-Gm-Message-State: AB4q+uGLPQkwDfbCBBITsqWRFKBiHgtnCuD9sRLlkcLqH88xSwMbwmhT
	9Ckfk+rFgWbucl0GisrEnbtX6I6XNHpr8+HccGsM3/Y12FLcI0UgLupJMrYUvczk2bw+vSspYM5
	o1/oXcSQkZNK87P7abr9Xh4mhGKtLiYaS+hnzfT/6f30+27Vp62ryUAf5iIIARiCg
X-Gm-Gg: AZFdTZft70zlaU0XIChOvXBDKh/uH9numr9VISdHO4kLib02k8bWj/RnEAN5GGILEjX
	+bRdphBz5ozTfuDWapi3B7VGh6dEWpSE7nnukhT8RVtiUCjiXxvqAYNALyfF0MaGwBbKE8Tp7bv
	Qijcyk4zHsvqs5pucp7DP665zxbX7tErQDwBukOJxi+FMksWU39sn/Se0Hox54/cNbkpytuhN1D
	OUqvvQFG1Hx9ovzoMZxn+7zNHMb+aHyw3v46EBfNefOrfRhVfZhHZo/EQ8DSvOPPKqziaz4OTsS
	2rah0aI911kW1AY/dYWMyqXI5Z/9CW7DeqvR3AIQYw/vHW3PRtrWXxDkCCQP2WuuAaU/d/dJKIf
	CebpBYrnham7S+VTbsTfkxWOzRn3/WYkplmruitRv5H5kjWmmxf34UXhNgojZKxLSAuJGG6g=
X-Received: by 2002:a05:6123:420c:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f1a16ca120mr407808e0c.1.1797332651404;
        Tue, 15 Dec 2026 03:04:11 -0800 (PST)
X-Received: by 2002:a05:6123:420c:20b0:5f0:4838:5641 with SMTP id 71dfb90a1353d-5f1a16ca120mr407775e0c.1.1797332650837;
        Tue, 15 Dec 2026 03:04:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f908bsm46036766b.27.2026.12.15.03.04.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:04:09 -0800 (PST)
Message-ID: <70014353-5030-42a1-8bbf-413f6223d46a@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:04:06 +0100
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
Subject: Re: [PATCH 2/3] phy: qcom: qmp-combo: Add Milos support
To: Xilin Wu <sophon@radxa.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>,
        dragon@radxa.com
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
 <20261211-milos-combo-phy-v1-2-a3676a0fb109@radxa.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-milos-combo-phy-v1-2-a3676a0fb109@radxa.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX6H5T+HlzXMdR
 roB2QflrPQnI8NlRbJBvXA6Ma3XtG/5A3/ASFgcLuBpx9KNszaY2eI5Ekzd84bNRdQ6TsDVQFFG
 gI6q86gG3xAj88zb2Hh6c3F5telxUZQ=
X-Proofpoint-ORIG-GUID: WxDCPtmRUtOD-KpUjy40TPVFKMpV1Qmn
X-Proofpoint-GUID: WxDCPtmRUtOD-KpUjy40TPVFKMpV1Qmn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MyBTYWx0ZWRfX+wbBIwbnFDxN
 ikUTEPSYXS5cjFYxd9hfM290sHTPwtEzhdypafBEWEoexwd4CoNilsw9Q5UNW7yf5Dnu+UbZZJM
 ArneEPaTv402JDr6ZKYLvF3Y3bsNOxnvdUA8aIZTczLvB85NYMeWjY492oKy9kxiQ9vgGDGPDh9
 1OR9IM/McnJsD0hVTJS9zn26JokKxHGRoVclxmvgEWEJZweFW/35JAXdQSz51Ki9K2wgMaLkdL+
 dpE5u03MAsUUPYtKTlYycSG0newTtCIl78l9pdbWI03LBjWjtAtuCc73AxMw7FcKCWnZLkB3P79
 LuKd5+YK/AFMFBPhnSA7WHTBzaGDxsc8llNvH7zoo4VjvEqMnvYanrcLb5eYhTc36dQAXVLIPDf
 6zfhhbuF40r9GCZ1Wh4mgDmCG4GmfO0xqgXo1lR09iBQ2zQxl8kCEvURogHiNnklM0V4PL43y5q
 iv7naRADGy4Pn/SQ+Dw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b211ead cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=ksxQWNrZAAAA:8 a=EUspDBNiAAAA:8 a=IXU4I9wpi6FiVqUT07UA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22 a=l7WU34MJF0Z5EO9KEJC3:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150043

On 12/11/26 11:59 AM, Xilin Wu wrote:
> Qualcomm Milos has a 4nm QMP USB3/DP combo PHY with a 19.2 MHz reference
> clock, using the V6 register layout and resource offsets.
> 
> Its USB3 initialization sequence is a combination of existing tables:
> the SAR2130P SerDes, the SM8475 RX and the SM8550 TX, PCS and PCS_USB
> tables. This only differs from SM8475 in also programming
> POWER_STATE_CONFIG1 from the SM8550 PCS_USB table, so add a separate
> configuration for it.
> 
> The DisplayPort side uses the v6 v1 PLL tables together with the same
> voltage swing and pre-emphasis settings as SM8550.
> 
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
