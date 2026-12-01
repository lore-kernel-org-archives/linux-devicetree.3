Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143382;
	b=0CV3dprwe7CHYBDWW6YrxfvmQ7ZVBNpyMXQiQ/6Mqc8ENt/GWuYVCEmCwxuUzRyKJg0c
	 Vw4uvMqgxhl02ldJdXS1QgAkO56tqAfOcLRtCbcFFrq6ISduCaa7K1JxkUti2gaPfwonM
	 3Si1o9Qc/Kd8QXAp9lRN6ublvpKbBWah9esmRPOC5A/+Cnx5SHGm0YkmW5D+tpUZQQnm5
	 MPlWUTkS28LBjSuSg0UuLu8K1htp6+twe8kggI2daYq7UBQvJh40Ivs4YAk0o/Zr5LnfZ
	 f9YOuA2m1Jm4aX9/h5snAmQ5szNfWSWMK3artGQBBDX77B3r9ZpzntYU0/jH2dlKyvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
	b=CNpQocAjrRsSnYFln6OyqrudJNr/imgrRvu9uvDQejZ1z+psqc1AxFdWq0U/zt4XQqtc
	 uKuQN93Cr7uheGn2cuoqrRcKiITNL6/89gegXv9JzZKUeEaukdYVUPA7M8II8BaZ02P53
	 8WC/0eAGN0c7dMKIXa3+aLd44aPyLHc7ZPRTbR0YzYLBkBGhOLbVaHkAI2bNLsmcUjBBl
	 dm2EXIgBQlRbLTruiTk2bbXNzo+BuvTRnb+9I4mnKChyChHC33fIUVWObG/z61hBWwjIP
	 L+b34g+1ICTgXZpHEPcSXeXZTUaLY/JlDdteHFFmPey3n5duQhpiZDZVJF/KqXeKGbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBBeuzHx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geCUKK2k;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EE8606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 16:43:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5EE8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hBBeuzHx;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geCUKK2k
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6lg31996731
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 16:43:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=hBBeuzHxrMh8lA+I
	0M3NXHWXiye7/zkdWl7r7Id9XwD458sRmH0VlWj367v+1on0XRPxHOH8sw3mTiw3
	3wTBo89wFw+EFT2GjmLjDhDRll4/wnpGPUL5vuyV9woIesONoINVR2X2GBbdgx56
	y2rTo+4AN4GVCK8CcADbNxC6e7Gu6WcpfPPznqSbFksLrbrpblIlo2B0OnrQE+u5
	52lS3eO6GtCRV+iL8up3sKcQBi8cTgdA4JWpxjHdAZ/3snUIammKDHZ80jhE4jha
	pmB2fEhdDrSEpBXIlkYoqP2LYQtvCjk+Ca7xH7orQwAzePSsSp8zuAN3b7BuOsmq
	riNZpg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9gnbmbks-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 16:43:01 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ee002e05f9so489925e0c.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 08:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796143380; x=1796748180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=geCUKK2k10aLI7lvLF41FplI1YKIeXUPYuIhu4fiv8VzqBNu+1+G703KS0pCETLgM4
         hkqtZaClPPXo+LrQzXDlW8+SmewkZRzSNZu+wG8pjM8P/5+ZU2nIlnNHfd3Ld+lm8YBw
         cvFAAuI5qhNxD2reoUlIjMq36RxXy9qh1kCWfIfUltszZK3RbK5uTxupB2by7x7o+yXj
         vKgv1g0/38647M+yVkcegUnTZusxaFHHvSKd/LZXM1ojTDZ/Hwc5TmE98gok9Ba9s66+
         CyPJHiBuqYlMsFgo2WMWdzzhNb8AogN6Dtp6f+b0G1B7xNB93CDTnaujmRAQf85EbpTI
         FyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143380; x=1796748180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=r4/b5Xr5bRU8EKFmPHhGZxNCuRbbz1hSVYKsj5EnHpw3KA1x4dWkL95cBAW9/Djiqb
         65a3fOVhzqgJEl0y7+E/qzp4l/3vDbd05Y5+5PwBSagKB2kKaUOMkp6pXwdvwpH9MBj0
         OFOVIbZ+aGcH9y9APL0QjHHqS7BHOlXB0G+znlgN19+WKFMIVdGvNEwMZiolm0NdArRQ
         CBC+zadHWgojfqoptjYuCqrVpYdX+7DIcyKuelNhbyr4dn6nOyMrhqax4MktyGOGWZrT
         kZgfNGbdawSQ7supbO4WyIwmU4ZDrJuIzfAE3tA3KJ0kwS09G1wuU0HmRQc4lP3UaDUZ
         gZMA==
X-Forwarded-Encrypted: i=1; AL+hErEGeAaLu6Htjm+QGuvVH6yLVyRKL+56nWP5QtiiF4/MaSuUH7BFckdPuFAn1wC60asLLHcfHLL/zBwq@vger.kernel.org
X-Gm-Message-State: APuU4Z9RAq19aJ66zw/SMsLI16yUengM445sR9Behd8kl5eUFm/a3Kz1
	3OuP7oucWIm8h+trWES39v6KsLG16oElDa2IwPOn+lKZDnPuZ1BV91mdZF/ilCU/LEJUFwWW77Q
	UU07QTTFnlQAcZBZanw/u8+ww1rjlh8PR/yFaRnkqsl3aKKOcaFMuWiLwaoge5Vaq
X-Gm-Gg: AZFdTZeGUIJKt31JxE9PMwyTzjNHjT3PRckV4n1zBncgohzgxQh6paG/wFWA2r5tyPV
	UCWa2NQSm75ie5Vww6jrpSxUAUs2g2GFV+KiKSzzsvDQDD5PZWv0EbWvjVM6Vq/fMgqBnHRUQwx
	DWdHvFVGWwFdievVH85PmRe5/MeNerGtox1mU3eGN2CWMbMSKxycdXHOdnG59zvu5341OUr5L3z
	c/8XisRN2TTI/XmRNAm38nZYkfGPgAApYqwZALy6/KhLbY44MXJZb87+/IzB0T1UDAoUfkvEN/q
	qHxzpQFl/xLGbDPY9MQzNflTpWUT4d2IR91cjI0c5nvXTHpyJgiBZZmEVDJvwksXD2i7/PWaI9M
	XzzqsphOq3u69t8jHf92WlCbkP8gtpCGAGmFy28PjBDRFAUzid0F+cVoEtcM1U1/P0ryniw==
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr24495157e0c.0.1796143380080;
        Tue, 01 Dec 2026 08:43:00 -0800 (PST)
X-Received: by 2002:a05:6122:8495:b0:5ce:23fe:84d8 with SMTP id 71dfb90a1353d-5ee8ad0e69dmr24495109e0c.0.1796143379558;
        Tue, 01 Dec 2026 08:42:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1257436466b.62.2026.12.01.08.42.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:42:58 -0800 (PST)
Message-ID: <b640aa76-98e7-4040-9605-c63d4268ea14@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 17:42:55 +0100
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
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Y9BtIReN c=1 sm=1 tr=0 ts=6b0ef915 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfX6Q0w8Ta7vh4D
 a8o1tTK0hgmgvyB6K4Jolmm5ep952X3+WJlU4/mvct6507d72dJQyLGFlwZgNARBg3Qpge/f/Li
 iLaaimqVttdHgO+XX7HJwkQiIljdpE0=
X-Proofpoint-GUID: J_gzNGoa1BAQBMEsnTz7-UkqHCSMcKlc
X-Proofpoint-ORIG-GUID: J_gzNGoa1BAQBMEsnTz7-UkqHCSMcKlc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2NiBTYWx0ZWRfX3n8e4qoA9Fye
 28wHA/pFOASRaZD56CjOH6MzL4I+AbMdxxkpyUvqZZ4HdrOpelx6Ms4p/BM1rUqjtJRxQG4j9j+
 +9yHJGb9hrXNVt2q74Cdhd65E60o3scoJayZQC1SL/qu+1ic/EWbDx22OPDMWD2eRJ5Xd4yJy/R
 N5mZpv2dkwUejtJ4e4qy3A4Ahr0aIOxnV1T7j6L8GKhgagPTsxrkmzyVU6a/LpIl8jsjiR4VKon
 SdfQgJf1T9gq5ZNdMd1wY44d9hd5rL5aRunLDRRUFjlUVH7kCPxCe0p9J+w7PKM7jPzxjzsL+OS
 afWahffiHqx15iWTJ27uTwMhPmLKi6MwT8AsK1HZ+ucKEL+R9iV1TDJRFB1HTElAmKMwyTe+iPK
 nAT6H6IHexQPVsDFuMihTRtbaP4O5JAaFK7ALNYJVYIDJ9iUUIKZQf3ytM/KNeGYBaf2GmG1sha
 JXq5E8zkMqcvrVx8yNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010066

On 12/1/26 4:31 PM, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
