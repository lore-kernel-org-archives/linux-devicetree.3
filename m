Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439356;
	b=I1Ha42mJwRaKhnvFq1YTA8Qwo2+wqDhieIqIU83ThhRmzb99+tcC6Iyzk8zTPkIAbL3U
	 LAm4zoktDWJsLY7BJj2u1+DdWgiENqKCWyH0LheGiRYT/TtxLgMdDSGQnTgS7yixghc5z
	 3MRYZ9zkIzEJY6OfnLgKNZ4HZEjODW0TCptyCVM2lRjrB3ygYqOuNUj98pfQTOragwgOk
	 P1bqh4n1/50mGokFSiiilM2SJt41A2AOLeSmEo44aPF3bz/lUBPniVkA+vWwXyk71Gx3Z
	 C5zqdpO9iTjWcYbm2E30Y6/L3HVnoqSa4J6Iry2k/XeSf7wmPIkVM8vK8Hl3JBfjEcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439356;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=;
	b=IheMrTzWetbha7vr+VF9b0sgRW6WXFxV/jDQZr8AdFWKEVPTx8vRZ5FWURjwGOyHqMgX
	 7JS4YSD98he727DS53Q0qH+6AkDQZy6TqVfd+U5Dm0/djvJWwZDZBUwgMVZrD6N/sl2A9
	 O0acstlVZb+g/8JEMoTQY+YLSRfdGGE0WaqaCKhBcifPMb1mdhMQW5DLs3GUh2XDKy+nd
	 pQleHewxpfUhdsl05rpv4n2GE4iHfVuXpeNvYcIpsE7HOgOCS2PwK8jBOdXt7vv785sF6
	 3Rd4VuE0/sV4/GS2B+Dwme+tsLK/kiPyrDVGGI+ip6cnpHRG46jsX/jdg2QHKuZbUiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lnd01/Gk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QkmuwGy/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D372606A683
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D372606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnd01/Gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkmuwGy/
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3pG113223930
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:29:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=; b=lnd01/Gkg12Yh8Va
	Nq9YHy3bwcaMqSoIGGyXKv65XuxV/j7jZkdYeD74Ceo6yzMcx3gMHnriOBkNoUPs
	h/81FWvK11aBeJ/tz1l/2VLdKta76m5MD69I9XEKtfgX25JqtNMkqctz8eaPHIDb
	3uKoBA89L9MbsDZNLTI+JZ6xkEMaoVzWBxq6E5sZNMCeE7fawHJ28yQRHwyxEqqV
	AGqaUC7rV4JuWJhHKnvmZVoVJdHaZdFxY+VN8Cw5FZI2bjxoFMtA3yCi9aVyFvPg
	7ZEt+ytet27DxQopoXZzGRhSFPGhJTXkaZ8RGM2Ho5FI7yzgBcRojbNjA40wsYel
	s8c4Vg==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh46te-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:29:14 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so4078279b3a.0
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 22:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798439353; x=1799044153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=;
        b=QkmuwGy/48JumVfoUxdB09128841wMBRXq3N0AnAw+KXnsbuhDVQH5j7d1pMAkon1D
         CWhc8DQPDeLK/dJwf3DMIkdNv0U/B92XvxAaA16v/wTUlBrqopcVLeuJVk+BSyeRYuCx
         cIwgD7DOY3WbljeyWxZPdLNWrjTqy//1/bTvcHImIEpaErKxvuz+Hz2awD/N9vydL4Ha
         gLgF+RDUJ4gRTSenZNQA8wHIH/lJOW2nfqo5oioiXGBxlaF74uqOae0jufvuHDaYIWFm
         +Z1I8HFt1kHFdSaMezQ/+SirsWztaRe1XvT9tRAwxD8iaZsCNgJO2ZwCD/Mohc20onq2
         qRfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439353; x=1799044153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=;
        b=G5NfLkNKlqLEw4NXnAk2D65IXz7Nz8ZxjCV+EQO3USdl3maSb1vEfR3D13UC/etbY8
         F5f1Il/cUoT0d6/dnaF0PZaKIw/911A3L9DsrKAf05T3J0gOG6QDp/alXSTcERB5mZZy
         UxBTwYas0NxYzjDdGVrstg4mKxVmJZi+DCwFOhnMuHB+yfzf06a3tzvprril2CBHieQv
         7OYQdrWYthUeDUaQ0tvo5HiZmRfqFbSyzLFvSooU9GizK5c424DLYzjTrHu9W4dBQqOP
         OtFoWJwGHLp+ewTkwmMRwFVyu7vcbi9b0/qPG08Zyoc350xZ2pKhad7tRdFAYijhc2V2
         ShLA==
X-Forwarded-Encrypted: i=1; AL+hErEEUHNpF+Yh+GRIsklfJoJJJ9CkWuGJXi7a2Cx1liRYofbSNePgVLpzqnoPvN6TtD5fhyQPV7OrqobL@vger.kernel.org
X-Gm-Message-State: AB4q+uFewaCZCv7p99SwaCtLDkm0SJ+0XKI09ii0jYIxFCiYYdHxaYKc
	2kVvVtgY834XgEgiVkKSkfa/xelaYxGnEw6umeD1TEpWh+ymh0el8ZqsPl8PIZbIwD2Dn75Kjqz
	lA0y+S9WQpoSNlSySQ2fbPnbm+nrw6sdyijB5q9AKFlfRfxEYk7Qp3+eeOT4Q/QdC
X-Gm-Gg: AZFdTZfmx+7vTglm0M7A6dRMOR7sYV54CTxRqZVGNv5gnpHQjxnuj1TbVoOyNGavyUr
	GK2/Bjbf/S5NB8vCtIsxV1HglbaLAKD5YPyf3ktIYs5cgDUKomOs1w8tW1Q8W+CNAJ7dasPW2mI
	cLNPCy5s7aOpxudm29Sic2Oui9G2p0aVB3orzc2S5M5IMmP4h0ks6XTq7PkSNjMINodjqvfTVH8
	Iw2nSiE9ZyS/N5tVN3m35VSBuXL7xkTZhvfG6FFMpLmJxF93QNCyZh8C3b5twR83rbEhfAZFatO
	i509LC7TVnnJqttSNBC1iR2vNJ+zX9EKJKrN+OoZcr9WXI/zaCthEe7nvvSQ0MCcN/CAOiSXn5M
	UyrO/GHL0h8Md5Mf1hUGeQF6Vl+4qVIpghHX1XZMoRq6feOHIZ5P/pXSiv7QmX063NaVenbSTnR
	Pz4ooYGrv8joSknQ==
X-Received: by 2002:a05:6a00:3d55:b0:8f2:288b:5e31 with SMTP id d2e1a72fcca58-8f274dc257cmr14861617b3a.35.1798439353369;
        Sun, 27 Dec 2026 22:29:13 -0800 (PST)
X-Received: by 2002:a05:6a00:3d55:b0:8f2:288b:5e31 with SMTP id d2e1a72fcca58-8f274dc257cmr14861594b3a.35.1798439352691;
        Sun, 27 Dec 2026 22:29:12 -0800 (PST)
Received: from [172.20.10.2] ([223.238.173.212])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm19397308b3a.34.2026.12.27.22.29.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 22:29:12 -0800 (PST)
Message-ID: <acaa4ad3-c214-414b-802f-3f9171aa1b11@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:59:08 +0530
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
Subject: Re: [PATCH v3] arm64: dts: qcom: shikra: Raise CPU critical trips
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261224-shikra_crit_trip-v3-1-6942a4ad5234@oss.qualcomm.com>
 <sashiko-outbox-287205@kernel.org>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-287205@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX+U5+SvmrhRKZ
 CQu7U/6yLFGZslCC6cNRg5+dmbinChtUM7ajzXb6RVCl4CSZTqjn+0KOqzWqNIsL45MGBqa94mQ
 RfZ4cAfF+lWZwNGylwqZspQpaPEtMay8YzegTuDTu1Mki9K/rwTFOQqEu4mpd11FsGkljDNQ52Q
 WqckmiJ1iI5p5l6xULHPhWdmeldCfeyAlD42Ac77vISusnzeMNy2G/kBbOOyNnUrLpvWomcz5OA
 sCSpFb1laFlw/nyTg9ae18QmG97LVSXzvWJ0uNwsKOkzSykPwq/HizDUx8NdvLWQYRSkQognduC
 vu3fyUUrsqE6jwYwaKgdGLXYM5jE60+vpPlA97ZjXrtfQTiC1TBGAOnzyiZ7qECy7UQo4Kndtk2
 wRIbpVMs26vB3V4c5C4gNbE6dFw8ZuM3Qe4kRqm8mODhvOtlc/oYcUYw3kYhkkZU7d2DodVKoiN
 iFeX6KdHHbD5wsbseew==
X-Proofpoint-ORIG-GUID: up4Dgnp9-STKTFsk_04v7K9tFjKRWKBw
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b3201ba cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=XeaSKY+7kKrXejqdByupuA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W-4vq97FnXmicDQ6cmAA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX1uYX0urqS9s0
 LGrLn+NMBr+uholGr5rXvYJ2Y7dlyrh9hRyupYqsLTkdwEpPnYJhBZhX/jolH5S+Ypd8/tYwf/m
 HEbv5EVQUcS8O//SgU/R42iZ1HunoME=
X-Proofpoint-GUID: up4Dgnp9-STKTFsk_04v7K9tFjKRWKBw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280024



On 12/24/2026 4:13 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: shikra: missing Fixes trailer for critical
>    trip fix
> --
> 
> commit 7afef4c7b601f11cde94365a00fa7e1bb956280d
> Author: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
> 
>> arm64: dts: qcom: shikra: Raise CPU critical trips
>>
>> Shikra CPU thermal protection is split across firmware, Linux and
>> hardware. Firmware owns the CPU and CPUSS mitigation steps at 115 C and
>> 117 C, while hardware shutdown remains the last-resort cutoff at 120 C.
>>
>> The platform thermal design leaves Linux as the graceful software shutdown
>> path at 118 C. Keeping the CPU and CPUSS critical trips at 115 C makes
>> Linux treat the first firmware mitigation point as fatal and can shut the
>> system down before firmware completes its mitigation sequence.
>>
>> Move the CPU and CPUSS critical trips to the 118 C Linux shutdown
>> threshold so firmware mitigation can run first while Linux still shuts
>> down before the hardware cutoff.
>>
>> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
> 
> [Severity: Low]
> This looks like a bug fix for the CPU and CPUSS thermal trips introduced
> at 115 C, which can trigger a premature Linux shutdown before firmware
> mitigation completes.  Should this include:

This is not a bug fix, The change is intended to align the Linux 
critical trip with the platform shutdown threshold.

> 
>    Fixes: adf87a37cfc9 ("arm64: dts: qcom: shikra: Enable TSENS and thermal zones")
> 

